import 'package:expense_tracker/features/notification_parser/data/duplicate_notification_detector.dart';
import 'package:expense_tracker/features/notification_parser/domain/parsed_notification_result.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('flags likely duplicates from matching fingerprint and time window', () {
    final detector = DuplicateNotificationDetector();
    final now = DateTime(2026, 4, 9, 10, 30);
    final candidate = ParsedNotificationResult(
      payloadVersion: 1,
      parserRuleVersion: 'phase4.v1',
      parserProfileId: 'banking_alerts_v1',
      sourcePackageName: 'com.bank.app',
      sourceAppLabel: 'Bank App',
      notificationKey: 'bank|1',
      notificationTag: 'txn',
      sourceChannelId: 'transactions',
      postedAt: now,
      isOngoing: false,
      rawTitle: 'Card purchase',
      rawText: 'Purchase at Tomoca Bole ETB 250.00',
      rawSubText: null,
      rawExtras: const <String, String>{},
      assembledText: 'Purchase at Tomoca Bole ETB 250.00',
      normalizedText: 'purchase at tomoca bole etb 250.00',
      duplicateFingerprint: 'abc123',
      outcome: ParserOutcome.expenseCandidate,
      direction: TransactionDirection.expense,
      amountMinor: 25000,
      currencyCode: 'ETB',
      merchantName: 'Tomoca Bole',
      baseConfidenceScore: 0.82,
      confidenceScore: 0.82,
      duplicateLikelihood: DuplicateLikelihood.none,
      duplicateTransactionIds: const <int>[],
      stageTraces: const <ParserStageTrace>[],
    );

    final result = detector.detect(
      candidate: candidate,
      persistedTransactions: [
        DuplicateComparableNotification(
          transactionId: 42,
          sourcePackageName: 'com.bank.app',
          notificationKey: 'bank|older',
          notificationTag: 'txn',
          duplicateFingerprint: 'abc123',
          normalizedText: 'purchase at tomoca bole etb 250.00',
          amountMinor: 25000,
          merchantName: 'Tomoca Bole',
          occurredAt: now.subtract(const Duration(minutes: 3)),
        ),
      ],
      recentResults: const <ParsedNotificationResult>[],
    );

    expect(result.likelihood, DuplicateLikelihood.likely);
    expect(result.duplicateTransactionIds, [42]);
    expect(result.confidencePenalty, greaterThan(0));
  });
}
