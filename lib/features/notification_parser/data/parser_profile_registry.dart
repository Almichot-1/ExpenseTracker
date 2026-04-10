import 'package:expense_tracker/features/notification_bridge/domain/normalized_notification_event.dart';
import 'package:expense_tracker/features/notification_parser/domain/parser_profile.dart';

class ParserProfileRegistry {
  ParserProfile selectProfile(NormalizedNotificationEvent event) {
    final packageName = event.packageName.toLowerCase();
    for (final profile in _profiles) {
      if (profile.matchesPackage(packageName)) {
        return profile;
      }
    }

    final sourceLabel = '${event.appLabel} ${event.packageName}'.toLowerCase();
    if (sourceLabel.contains('wallet') ||
        sourceLabel.contains('telebirr') ||
        sourceLabel.contains('money')) {
      return _mobileWalletProfile;
    }

    return _genericProfile;
  }

  static const ParserProfile _bankingAlertsProfile = ParserProfile(
    id: 'banking_alerts_v1',
    label: 'Banking alerts',
    packageKeywords: <String>[
      'bank',
      'cbe',
      'dashen',
      'abyssinia',
      'awash',
      'boa',
      'hibret',
      'coop',
      'amole',
    ],
    transactionKeywords: <String>[
      'transaction',
      'purchase',
      'payment',
      'transfer',
      'withdraw',
      'atm',
      'pos',
      'merchant',
      'card',
      'account',
    ],
    expenseKeywords: <String>[
      'spent',
      'debited',
      'paid',
      'purchase',
      'withdrawn',
      'cash out',
      'transfer to',
      'dr',
    ],
    incomeKeywords: <String>[
      'credited',
      'received',
      'deposit',
      'refund',
      'salary',
      'cash in',
      'transfer from',
      'cr',
    ],
    suppressionKeywords: <String>[
      'otp',
      'one time password',
      'verification code',
      'password',
      'login',
      'promo',
      'offer',
      'statement ready',
      'loan reminder',
    ],
    balanceKeywords: <String>[
      'balance',
      'available',
      'remaining',
      'avl',
      'ledger',
    ],
    expenseMerchantMarkers: <String>[
      'purchase at',
      'paid to',
      'payment to',
      'merchant',
      'pos at',
      'at',
      'to',
    ],
    incomeMerchantMarkers: <String>[
      'received from',
      'credited from',
      'from',
      'deposit from',
    ],
  );

  static const ParserProfile _mobileWalletProfile = ParserProfile(
    id: 'mobile_wallet_alerts_v1',
    label: 'Mobile wallet alerts',
    packageKeywords: <String>[
      'wallet',
      'telebirr',
      'mbirr',
      'm-birr',
      'mpesa',
      'ebirr',
      'money',
    ],
    transactionKeywords: <String>[
      'merchant payment',
      'cash out',
      'cash in',
      'sent',
      'received',
      'payment',
      'transfer',
      'wallet',
      'merchant',
      'agent',
    ],
    expenseKeywords: <String>[
      'merchant payment',
      'cash out',
      'sent to',
      'paid to',
      'debited',
      'transfer to',
    ],
    incomeKeywords: <String>[
      'cash in',
      'received from',
      'credited',
      'deposit',
      'refund',
      'transfer from',
    ],
    suppressionKeywords: <String>[
      'otp',
      'verification',
      'promo',
      'offer',
      'welcome',
      'invitation',
    ],
    balanceKeywords: <String>[
      'balance',
      'available',
      'remaining',
      'wallet balance',
    ],
    expenseMerchantMarkers: <String>[
      'merchant payment to',
      'paid to',
      'sent to',
      'to',
      'merchant',
    ],
    incomeMerchantMarkers: <String>['received from', 'cash in from', 'from'],
  );

  static const ParserProfile _genericProfile = ParserProfile(
    id: 'generic_fallback_v1',
    label: 'Generic fallback',
    packageKeywords: <String>[],
    transactionKeywords: <String>[
      'transaction',
      'purchase',
      'payment',
      'transfer',
      'sent',
      'received',
      'credited',
      'debited',
      'withdraw',
      'merchant',
    ],
    expenseKeywords: <String>[
      'spent',
      'debited',
      'paid',
      'purchase',
      'sent',
      'withdrawn',
      'deducted',
    ],
    incomeKeywords: <String>[
      'credited',
      'received',
      'deposit',
      'refund',
      'salary',
    ],
    suppressionKeywords: <String>[
      'otp',
      'verification code',
      'password',
      'login',
      'offer',
      'promo',
    ],
    balanceKeywords: <String>[
      'balance',
      'available balance',
      'remaining balance',
    ],
    expenseMerchantMarkers: <String>['purchase at', 'paid to', 'at', 'to'],
    incomeMerchantMarkers: <String>['received from', 'from'],
  );

  static const List<ParserProfile> _profiles = <ParserProfile>[
    _mobileWalletProfile,
    _bankingAlertsProfile,
  ];
}
