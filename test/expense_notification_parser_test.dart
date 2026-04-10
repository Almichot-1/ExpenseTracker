import 'package:expense_tracker/features/notification_bridge/domain/normalized_notification_event.dart';
import 'package:expense_tracker/features/notification_parser/data/expense_notification_parser.dart';
import 'package:expense_tracker/features/notification_parser/domain/parsed_notification_result.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final parser = ExpenseNotificationParser();

  test(
    'extracts expense amount, merchant, and confidence from bank alerts',
    () {
      final result = parser.parse(
        event: const NormalizedNotificationEvent(
          payloadVersion: 1,
          notificationKey: 'bank|expense|1',
          packageName: 'com.bank.app',
          appLabel: 'Bank App',
          title: 'Card purchase',
          text: 'Your account was debited ETB 250.00 purchase at Tomoca Bole',
          subText: 'Available balance ETB 4,500.00',
          postTime: 1710000000000,
          isOngoing: false,
          channelId: 'transactions',
          tag: 'txn',
          extras: {'android.bigText': 'Purchase at Tomoca Bole ETB 250.00'},
        ),
        enabledPackages: const {'com.bank.app'},
      );

      expect(result.outcome, ParserOutcome.expenseCandidate);
      expect(result.direction, TransactionDirection.expense);
      expect(result.amountMinor, 25000);
      expect(result.currencyCode, 'ETB');
      expect(result.merchantName, 'Tomoca Bole');
      expect(result.parserProfileId, 'banking_alerts_v1');
      expect(result.baseConfidenceScore, greaterThanOrEqualTo(0.7));
    },
  );

  test('classifies credits as income instead of expense', () {
    final result = parser.parse(
      event: const NormalizedNotificationEvent(
        payloadVersion: 1,
        notificationKey: 'wallet|income|1',
        packageName: 'com.telebirr.app',
        appLabel: 'telebirr',
        title: 'Wallet update',
        text: 'You received ETB 1,250.50 from Abebe',
        subText: null,
        postTime: 1710000000500,
        isOngoing: false,
        channelId: 'wallet',
        tag: 'wallet',
        extras: {'android.bigText': 'Cash in from Abebe ETB 1,250.50'},
      ),
      enabledPackages: const {'com.telebirr.app'},
    );

    expect(result.outcome, ParserOutcome.incomeCandidate);
    expect(result.direction, TransactionDirection.income);
    expect(result.amountMinor, 125050);
    expect(result.merchantName, 'Abebe');
    expect(result.parserProfileId, 'mobile_wallet_alerts_v1');
  });

  test('ignores weak non-transaction notifications from monitored sources', () {
    final result = parser.parse(
      event: const NormalizedNotificationEvent(
        payloadVersion: 1,
        notificationKey: 'bank|otp|1',
        packageName: 'com.bank.app',
        appLabel: 'Bank App',
        title: 'Verification code',
        text: 'Your OTP is 123456. Do not share it with anyone.',
        subText: null,
        postTime: 1710000000900,
        isOngoing: false,
        channelId: 'security',
        tag: null,
        extras: {},
      ),
      enabledPackages: const {'com.bank.app'},
    );

    expect(result.outcome, ParserOutcome.ignoredNonTransaction);
    expect(result.amountMinor, isNull);
    expect(result.direction, TransactionDirection.unknown);
    expect(
      result.stageTraces.any(
        (trace) =>
            trace.stage == ParserStage.expenseSignalDetection &&
            trace.passed == false,
      ),
      isTrue,
    );
  });
}
