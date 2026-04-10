import 'package:flutter_test/flutter_test.dart';

import 'package:expense_tracker/features/notification_bridge/domain/normalized_notification_event.dart';

void main() {
  test('parses normalized payloads defensively', () {
    final notification = NormalizedNotificationEvent.fromMap({
      'payloadVersion': 1,
      'packageName': 'com.bank.app',
      'postTime': '1710000000000',
      'isOngoing': 'true',
      'extras': {'android.bigText': 'Spent 120.00 ETB at Cafe', 'attempt': 2},
    });

    expect(notification.notificationKey, 'com.bank.app:1710000000000');
    expect(notification.packageName, 'com.bank.app');
    expect(notification.appLabel, 'com.bank.app');
    expect(notification.isPayloadVersionSupported, isTrue);
    expect(notification.isOngoing, isTrue);
    expect(notification.extras['attempt'], '2');
  });
}
