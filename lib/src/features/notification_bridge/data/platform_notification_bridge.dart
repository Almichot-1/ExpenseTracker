import 'package:flutter/services.dart';

import '../domain/models/normalized_notification.dart';
import '../domain/notification_bridge.dart';
import 'notification_bridge_channels.dart';

class PlatformNotificationBridge implements NotificationBridge {
  const PlatformNotificationBridge();

  static const MethodChannel _methodChannel = MethodChannel(
    NotificationBridgeChannels.methodChannelName,
  );
  static const EventChannel _eventChannel = EventChannel(
    NotificationBridgeChannels.eventChannelName,
  );

  @override
  Future<bool> isNotificationAccessGranted() async {
    final granted = await _methodChannel.invokeMethod<bool>(
      'isNotificationAccessGranted',
    );

    return granted ?? false;
  }

  @override
  Future<void> openNotificationListenerSettings() async {
    await _methodChannel.invokeMethod<void>('openNotificationListenerSettings');
  }

  @override
  Stream<NormalizedNotification> watchNotifications() {
    return _eventChannel.receiveBroadcastStream().map((dynamic event) {
      if (event is! Map) {
        throw const FormatException(
          'Notification bridge emitted an unexpected payload.',
        );
      }

      return NormalizedNotification.fromMap(Map<Object?, Object?>.from(event));
    });
  }
}
