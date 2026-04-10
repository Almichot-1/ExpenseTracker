import 'package:expense_tracker/features/notification_bridge/domain/normalized_notification_event.dart';
import 'package:expense_tracker/features/source_apps/domain/installed_source_app.dart';
import 'package:flutter/services.dart';

abstract final class NotificationBridgeChannels {
  static const String commandChannel =
      'com.expensetracker.expense_tracker/notification_bridge/methods';
  static const String eventChannel =
      'com.expensetracker.expense_tracker/notification_bridge/events';
}

class PlatformNotificationBridgeClient {
  PlatformNotificationBridgeClient();

  static const MethodChannel _commandChannel = MethodChannel(
    NotificationBridgeChannels.commandChannel,
  );
  static const EventChannel _eventChannel = EventChannel(
    NotificationBridgeChannels.eventChannel,
  );

  Future<bool> isNotificationAccessGranted() async {
    final granted = await _commandChannel.invokeMethod<bool>(
      'isNotificationAccessGranted',
    );

    return granted ?? false;
  }

  Future<void> openNotificationListenerSettings() {
    return _commandChannel.invokeMethod<void>(
      'openNotificationListenerSettings',
    );
  }

  Future<List<InstalledSourceApp>> getInstalledApps() async {
    final result = await _commandChannel.invokeMethod<List<dynamic>>(
      'getInstalledApps',
    );
    if (result == null) {
      return const <InstalledSourceApp>[];
    }

    return result
        .whereType<Map<Object?, Object?>>()
        .map(InstalledSourceApp.fromMap)
        .toList(growable: false);
  }

  Stream<NormalizedNotificationEvent> watchNormalizedNotifications() {
    return _eventChannel.receiveBroadcastStream().map((dynamic event) {
      if (event is! Map) {
        throw const FormatException(
          'Notification bridge emitted an unexpected payload.',
        );
      }

      return NormalizedNotificationEvent.fromMap(
        Map<Object?, Object?>.from(event),
      );
    });
  }
}
