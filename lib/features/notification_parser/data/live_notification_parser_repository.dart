import 'dart:async';

import 'package:expense_tracker/core/database/app_database.dart';
import 'package:expense_tracker/features/notification_bridge/data/notification_bridge_repository.dart';
import 'package:expense_tracker/features/notification_bridge/domain/normalized_notification_event.dart';
import 'package:expense_tracker/features/notification_parser/data/duplicate_notification_detector.dart';
import 'package:expense_tracker/features/notification_parser/data/expense_notification_parser.dart';
import 'package:expense_tracker/features/notification_parser/data/notification_parser_repository.dart';
import 'package:expense_tracker/features/notification_parser/domain/parsed_notification_result.dart';
import 'package:expense_tracker/features/source_apps/data/source_app_repository.dart';
import 'package:expense_tracker/features/transactions/data/transaction_repository.dart';
import 'package:flutter/foundation.dart';

class LiveNotificationParserRepository implements NotificationParserRepository {
  LiveNotificationParserRepository({
    required NotificationBridgeRepository notificationBridgeRepository,
    required SourceAppRepository sourceAppRepository,
    required TransactionRepository transactionRepository,
    ExpenseNotificationParser? parser,
    DuplicateNotificationDetector? duplicateDetector,
  }) : _notificationBridgeRepository = notificationBridgeRepository,
       _sourceAppRepository = sourceAppRepository,
       _transactionRepository = transactionRepository,
       _parser = parser ?? ExpenseNotificationParser(),
       _duplicateDetector =
           duplicateDetector ?? DuplicateNotificationDetector();

  static const int _maxRecentResults = 20;
  static const Duration _duplicateLookbackWindow = Duration(minutes: 15);

  final NotificationBridgeRepository _notificationBridgeRepository;
  final SourceAppRepository _sourceAppRepository;
  final TransactionRepository _transactionRepository;
  final ExpenseNotificationParser _parser;
  final DuplicateNotificationDetector _duplicateDetector;
  final StreamController<ParsedNotificationResult> _parsedNotifications =
      StreamController<ParsedNotificationResult>.broadcast();
  late final StreamController<List<ParsedNotificationResult>>
  _recentResultsController =
      StreamController<List<ParsedNotificationResult>>.broadcast(
        onListen: () {
          if (_recentResults.isNotEmpty) {
            _recentResultsController.add(
              List<ParsedNotificationResult>.unmodifiable(_recentResults),
            );
          }
        },
      );

  StreamSubscription<Set<String>>? _enabledPackagesSubscription;
  StreamSubscription<NormalizedNotificationEvent>? _notificationSubscription;
  final List<ParsedNotificationResult> _recentResults =
      <ParsedNotificationResult>[];
  Set<String> _enabledPackages = const <String>{};
  bool _isStarted = false;

  @override
  Future<void> start() async {
    if (_isStarted) {
      return;
    }

    _enabledPackages = await _sourceAppRepository.getEnabledPackageNames();
    _enabledPackagesSubscription = _sourceAppRepository
        .watchEnabledPackageNames()
        .listen((packages) {
          _enabledPackages = packages;
        });

    _notificationSubscription = _notificationBridgeRepository
        .watchNormalizedNotifications()
        .listen((event) {
          unawaited(_handleNotification(event));
        }, onError: _handleStreamError);
    _isStarted = true;
  }

  @override
  Stream<ParsedNotificationResult> watchParsedNotifications() {
    return _parsedNotifications.stream;
  }

  @override
  Stream<List<ParsedNotificationResult>> watchRecentResults() {
    return _recentResultsController.stream;
  }

  @override
  void dispose() {
    unawaited(_enabledPackagesSubscription?.cancel());
    unawaited(_notificationSubscription?.cancel());
    unawaited(_parsedNotifications.close());
    unawaited(_recentResultsController.close());
  }

  Future<void> _handleNotification(NormalizedNotificationEvent event) async {
    try {
      final preliminary = _parser.parse(
        event: event,
        enabledPackages: _enabledPackages,
      );
      final persistedTransactions = await _transactionRepository
          .findForDuplicateCheck(
            sourcePackageName: event.packageName,
            from: event.postedAt.subtract(_duplicateLookbackWindow),
            to: event.postedAt.add(const Duration(minutes: 1)),
          );
      final duplicateCheck = _duplicateDetector.detect(
        candidate: preliminary,
        persistedTransactions: persistedTransactions
            .map(_toComparableTransaction)
            .toList(growable: false),
        recentResults: _recentResults,
      );
      final finalResult = preliminary.withDuplicateResolution(
        duplicateLikelihood: duplicateCheck.likelihood,
        duplicateTransactionIds: duplicateCheck.duplicateTransactionIds,
        confidenceScore:
            (preliminary.baseConfidenceScore - duplicateCheck.confidencePenalty)
                .clamp(0.0, 1.0)
                .toDouble(),
        trace: ParserStageTrace(
          stage: ParserStage.duplicateDetection,
          passed: duplicateCheck.likelihood == DuplicateLikelihood.none,
          summary: duplicateCheck.summary,
          details: duplicateCheck.details,
        ),
      );

      _recentResults.insert(0, finalResult);
      if (_recentResults.length > _maxRecentResults) {
        _recentResults.removeRange(_maxRecentResults, _recentResults.length);
      }

      _parsedNotifications.add(finalResult);
      if (!_recentResultsController.isClosed) {
        _recentResultsController.add(
          List<ParsedNotificationResult>.unmodifiable(_recentResults),
        );
      }
    } catch (error, stackTrace) {
      if (kDebugMode) {
        debugPrint(
          'Notification parser failed for ${event.packageName}: $error\n$stackTrace',
        );
      }

      final failedResult = ParsedNotificationResult(
        payloadVersion: event.payloadVersion,
        parserRuleVersion: ExpenseNotificationParser.parserRuleVersion,
        parserProfileId: 'generic_fallback_v1',
        sourcePackageName: event.packageName,
        sourceAppLabel: event.appLabel,
        notificationKey: event.notificationKey,
        notificationTag: event.tag,
        sourceChannelId: event.channelId,
        postedAt: event.postedAt,
        isOngoing: event.isOngoing,
        rawTitle: event.title,
        rawText: event.text,
        rawSubText: event.subText,
        rawExtras: event.extras,
        assembledText: '',
        normalizedText: '',
        duplicateFingerprint: '',
        outcome: ParserOutcome.failedParse,
        direction: TransactionDirection.unknown,
        amountMinor: null,
        currencyCode: null,
        merchantName: null,
        baseConfidenceScore: 0,
        confidenceScore: 0,
        duplicateLikelihood: DuplicateLikelihood.none,
        duplicateTransactionIds: const <int>[],
        stageTraces: <ParserStageTrace>[
          ParserStageTrace(
            stage: ParserStage.sourceFilter,
            passed: false,
            summary:
                'Parser execution failed before completing staged evaluation.',
            details: <String, String>{'error': error.runtimeType.toString()},
          ),
        ],
      );
      _recentResults.insert(0, failedResult);
      if (_recentResults.length > _maxRecentResults) {
        _recentResults.removeRange(_maxRecentResults, _recentResults.length);
      }
      _parsedNotifications.add(failedResult);
      if (!_recentResultsController.isClosed) {
        _recentResultsController.add(
          List<ParsedNotificationResult>.unmodifiable(_recentResults),
        );
      }
    }
  }

  void _handleStreamError(Object error, StackTrace stackTrace) {
    if (kDebugMode) {
      debugPrint('Parser stream error: $error\n$stackTrace');
    }
  }

  DuplicateComparableNotification _toComparableTransaction(
    Transaction transaction,
  ) {
    return DuplicateComparableNotification(
      transactionId: transaction.id,
      sourcePackageName: transaction.sourcePackageName ?? '',
      notificationKey: transaction.sourceNotificationKey,
      notificationTag: null,
      duplicateFingerprint: transaction.notificationFingerprint,
      normalizedText: transaction.normalizedText ?? '',
      amountMinor: transaction.amountMinor,
      merchantName: transaction.merchantDisplayName,
      occurredAt: transaction.occurredAt ?? transaction.capturedAt,
    );
  }
}
