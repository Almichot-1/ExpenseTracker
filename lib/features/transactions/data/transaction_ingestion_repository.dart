import 'dart:async';

import 'package:expense_tracker/features/draft_reminders/data/draft_reminder_repository.dart';
import 'package:expense_tracker/features/draft_reminders/domain/draft_reminder_request.dart';
import 'package:expense_tracker/features/draft_reminders/domain/draft_reminder_result.dart';
import 'package:expense_tracker/features/notification_parser/data/notification_parser_repository.dart';
import 'package:expense_tracker/features/notification_parser/domain/parsed_notification_result.dart';
import 'package:expense_tracker/features/transactions/domain/transaction_lifecycle.dart';
import 'package:flutter/foundation.dart';

import 'transaction_repository.dart';

abstract interface class TransactionIngestionRepository {
  Future<void> start();

  void dispose();
}

class LiveTransactionIngestionRepository
    implements TransactionIngestionRepository {
  LiveTransactionIngestionRepository({
    required NotificationParserRepository notificationParserRepository,
    required TransactionRepository transactionRepository,
    required DraftReminderRepository draftReminderRepository,
  }) : _notificationParserRepository = notificationParserRepository,
       _transactionRepository = transactionRepository,
       _draftReminderRepository = draftReminderRepository;

  final NotificationParserRepository _notificationParserRepository;
  final TransactionRepository _transactionRepository;
  final DraftReminderRepository _draftReminderRepository;

  StreamSubscription<ParsedNotificationResult>? _subscription;
  bool _isStarted = false;

  @override
  Future<void> start() async {
    if (_isStarted) {
      return;
    }

    _subscription = _notificationParserRepository
        .watchParsedNotifications()
        .listen(
          (result) {
            unawaited(_ingest(result));
          },
          onError: _handleStreamError,
        );
    _isStarted = true;
  }

  Future<void> _ingest(ParsedNotificationResult result) async {
    if (!result.shouldPersistDraft) {
      return;
    }

    final initialReminderStatus =
        result.duplicateLikelihood == DuplicateLikelihood.none
            ? TransactionReminderStatus.notScheduled
            : TransactionReminderStatus.suppressedDuplicate;

    final transaction = await _transactionRepository.createDraftFromParsedResult(
      result,
      reminderStatus: initialReminderStatus,
    );

    if (transaction == null) {
      return;
    }

    if (result.duplicateLikelihood != DuplicateLikelihood.none) {
      return;
    }

    final reminderResult = await _draftReminderRepository.postDraftReminder(
      _buildReminderRequest(result, transaction.id),
    );
    await _transactionRepository.updateReminderState(
      transactionId: transaction.id,
      reminderStatus: _mapReminderStatus(reminderResult.status),
      reminderNotificationId: reminderResult.notificationId,
      reminderSentAt: reminderResult.wasPosted ? DateTime.now() : null,
    );
  }

  DraftReminderRequest _buildReminderRequest(
    ParsedNotificationResult result,
    int transactionId,
  ) {
    final title = switch (result.outcome) {
      ParserOutcome.expenseCandidate => 'Classify expense draft',
      ParserOutcome.uncertainTransaction => 'Review possible expense',
      ParserOutcome.failedParse => 'Review captured transaction',
      ParserOutcome.incomeCandidate => 'Review captured transaction',
      ParserOutcome.ignoredNonTransaction => 'Review captured transaction',
    };

    final amountLabel = result.amountMinor == null
        ? null
        : '${result.currencyCode ?? 'ETB'} ${(result.amountMinor! / 100).toStringAsFixed(2)}';
    final merchantLabel = result.merchantName?.trim();
    final body = merchantLabel != null && merchantLabel.isNotEmpty
        ? '$merchantLabel${amountLabel != null ? ' | $amountLabel' : ''}'
        : amountLabel ?? 'Tap to review and classify it when you are ready.';

    return DraftReminderRequest(
      transactionId: transactionId,
      notificationId: transactionId,
      title: title,
      body: body,
    );
  }

  TransactionReminderStatus _mapReminderStatus(
    DraftReminderDeliveryStatus status,
  ) {
    switch (status) {
      case DraftReminderDeliveryStatus.posted:
        return TransactionReminderStatus.posted;
      case DraftReminderDeliveryStatus.permissionDenied:
        return TransactionReminderStatus.suppressedNoPermission;
      case DraftReminderDeliveryStatus.notificationsDisabled:
        return TransactionReminderStatus.suppressedNotificationsDisabled;
      case DraftReminderDeliveryStatus.failed:
        return TransactionReminderStatus.failed;
    }
  }

  void _handleStreamError(Object error, StackTrace stackTrace) {
    if (kDebugMode) {
      debugPrint('Transaction ingestion stream error: $error\n$stackTrace');
    }
  }

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
  }
}
