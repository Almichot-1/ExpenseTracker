import 'models/normalized_notification.dart';

abstract class NotificationBridge {
  Future<bool> isNotificationAccessGranted();

  Future<void> openNotificationListenerSettings();

  Stream<NormalizedNotification> watchNotifications();
}
