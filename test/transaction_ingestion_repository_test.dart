import 'dart:async';

import 'package:drift/native.dart';
import 'package:expense_tracker/core/database/app_database.dart';
import 'package:expense_tracker/features/draft_reminders/data/draft_reminder_repository.dart';
import 'package:expense_tracker/features/draft_reminders/domain/draft_reminder_request.dart';
import 'package:expense_tracker/features/draft_reminders/domain/draft_reminder_result.dart';
import 'package:expense_tracker/features/draft_reminders/domain/draft_reminder_tap.dart';
import 'package:expense_tracker/features/notification_parser/data/notification_parser_repository.dart';
import 'package:expense_tracker/features/notification_parser/domain/parsed_notification_result.dart';
import 'package:expense_tracker/features/transactions/data/transaction_ingestion_repository.dart';
import 'package:expense_tracker/features/transactions/data/transaction_repository.dart';
import 'package:expense_tracker/features/transactions/domain/transaction_lifecycle.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('persists expense drafts before posting reminder notifications', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    final parserRepository = _FakeNotificationParserRepository();
    final transactionRepository = TransactionRepository(database);
    final reminderRepository = _FakeDraftReminderRepository(
      onPost: (request) async {
        final transaction = await database.getTransactionById(request.transactionId);
        expect(transaction, isNotNull);
        expect(
          transaction!.classificationStatus,
          TransactionClassificationStatus.draft.storageValue,
        );
        return const DraftReminderResult(
          status: DraftReminderDeliveryStatus.posted,
          notificationId: 1,
        );
      },
    );
    final ingestionRepository = LiveTransactionIngestionRepository(
      notificationParserRepository: parserRepository,
      transactionRepository: transactionRepository,
      draftReminderRepository: reminderRepository,
    );

    addTearDown(database.close);
    addTearDown(parserRepository.dispose);
    addTearDown(reminderRepository.dispose);
    addTearDown(ingestionRepository.dispose);

    await ingestionRepository.start();

    final queuedTransactions = database.watchUnclassifiedTransactions().firstWhere(
      (items) => items.length == 1 && items.first.reminderStatus == 'posted',
    );

    parserRepository.emit(_buildParsedResult());

    final transactions = await queuedTransactions;
    expect(transactions.single.parseStatus, 'parsed_expense');
    expect(transactions.single.rawBody, contains('debited'));
    expect(transactions.single.reminderNotificationId, 1);
    expect(reminderRepository.requests, hasLength(1));
  });

  test('suppresses reminders for possible duplicates but keeps the draft reviewable', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    final parserRepository = _FakeNotificationParserRepository();
    final ingestionRepository = LiveTransactionIngestionRepository(
      notificationParserRepository: parserRepository,
      transactionRepository: TransactionRepository(database),
      draftReminderRepository: _FakeDraftReminderRepository(),
    );

    addTearDown(database.close);
    addTearDown(parserRepository.dispose);
    addTearDown(ingestionRepository.dispose);

    await ingestionRepository.start();

    final queuedTransactions = database.watchUnclassifiedTransactions().firstWhere(
      (items) => items.length == 1,
    );

    parserRepository.emit(
      _buildParsedResult(duplicateLikelihood: DuplicateLikelihood.possible),
    );

    final transactions = await queuedTransactions;
    expect(transactions.single.reminderStatus, 'suppressedDuplicate');
  });

  test('does not persist or remind likely duplicates', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    final parserRepository = _FakeNotificationParserRepository();
    final reminderRepository = _FakeDraftReminderRepository();
    final ingestionRepository = LiveTransactionIngestionRepository(
      notificationParserRepository: parserRepository,
      transactionRepository: TransactionRepository(database),
      draftReminderRepository: reminderRepository,
    );

    addTearDown(database.close);
    addTearDown(parserRepository.dispose);
    addTearDown(reminderRepository.dispose);
    addTearDown(ingestionRepository.dispose);

    await ingestionRepository.start();

    parserRepository.emit(
      _buildParsedResult(duplicateLikelihood: DuplicateLikelihood.likely),
    );
    await Future<void>.delayed(const Duration(milliseconds: 50));

    expect(await database.watchUnclassifiedTransactions().first, isEmpty);
    expect(reminderRepository.requests, isEmpty);
  });

  test('persists failed parses as drafts so they remain reviewable', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    final parserRepository = _FakeNotificationParserRepository();
    final ingestionRepository = LiveTransactionIngestionRepository(
      notificationParserRepository: parserRepository,
      transactionRepository: TransactionRepository(database),
      draftReminderRepository: _FakeDraftReminderRepository(),
    );

    addTearDown(database.close);
    addTearDown(parserRepository.dispose);
    addTearDown(ingestionRepository.dispose);

    await ingestionRepository.start();

    final queuedTransactions = database.watchUnclassifiedTransactions().firstWhere(
      (items) => items.length == 1,
    );

    parserRepository.emit(
      _buildParsedResult(
        outcome: ParserOutcome.failedParse,
        amountMinor: null,
        merchantName: null,
      ),
    );

    final transactions = await queuedTransactions;
    expect(transactions.single.parseStatus, 'failed_parse');
    expect(transactions.single.classificationStatus, 'draft');
  });
}

class _FakeNotificationParserRepository implements NotificationParserRepository {
  final StreamController<ParsedNotificationResult> _parsedController =
      StreamController<ParsedNotificationResult>.broadcast(sync: true);

  @override
  Future<void> start() async {}

  @override
  Stream<ParsedNotificationResult> watchParsedNotifications() =>
      _parsedController.stream;

  @override
  Stream<List<ParsedNotificationResult>> watchRecentResults() =>
      const Stream<List<ParsedNotificationResult>>.empty();

  void emit(ParsedNotificationResult result) {
    _parsedController.add(result);
  }

  @override
  void dispose() {
    unawaited(_parsedController.close());
  }
}

class _FakeDraftReminderRepository implements DraftReminderRepository {
  _FakeDraftReminderRepository({this.onPost});

  final Future<DraftReminderResult> Function(DraftReminderRequest request)? onPost;
  final List<DraftReminderRequest> requests = <DraftReminderRequest>[];

  @override
  Future<DraftReminderResult> postDraftReminder(DraftReminderRequest request) async {
    requests.add(request);
    return onPost?.call(request) ??
        const DraftReminderResult(
          status: DraftReminderDeliveryStatus.posted,
          notificationId: 1,
        );
  }

  @override
  Stream<DraftReminderTap> watchReminderTaps() =>
      const Stream<DraftReminderTap>.empty();

  @override
  void dispose() {}
}

ParsedNotificationResult _buildParsedResult({
  ParserOutcome outcome = ParserOutcome.expenseCandidate,
  DuplicateLikelihood duplicateLikelihood = DuplicateLikelihood.none,
  int? amountMinor = 25000,
  String? merchantName = 'Tomoca Bole',
}) {
  return ParsedNotificationResult(
    payloadVersion: 1,
    parserRuleVersion: 'phase4.v1',
    parserProfileId: 'banking_alerts_v1',
    sourcePackageName: 'com.bank.app',
    sourceAppLabel: 'Bank App',
    notificationKey: 'bank|tx|1',
    notificationTag: 'txn',
    sourceChannelId: 'transactions',
    postedAt: DateTime(2026, 4, 10, 9, 0),
    isOngoing: false,
    rawTitle: 'Card purchase',
    rawText: 'Your account was debited ETB 250.00 purchase at Tomoca Bole',
    rawSubText: 'Available balance ETB 4,500.00',
    rawExtras: const <String, String>{'android.bigText': 'Tomoca Bole'},
    assembledText: 'Card purchase Your account was debited ETB 250.00 purchase at Tomoca Bole',
    normalizedText: 'card purchase your account was debited etb 250.00 purchase at tomoca bole',
    duplicateFingerprint: duplicateLikelihood == DuplicateLikelihood.likely
        ? 'duplicate-fingerprint'
        : 'unique-fingerprint',
    outcome: outcome,
    direction: TransactionDirection.expense,
    amountMinor: amountMinor,
    currencyCode: 'ETB',
    merchantName: merchantName,
    baseConfidenceScore: 0.84,
    confidenceScore: 0.84,
    duplicateLikelihood: duplicateLikelihood,
    duplicateTransactionIds: const <int>[42],
    stageTraces: <ParserStageTrace>[
      ParserStageTrace(
        stage: ParserStage.confidenceScoring,
        passed: true,
        summary: 'Confidence is high enough to persist.',
      ),
    ],
  );
}
