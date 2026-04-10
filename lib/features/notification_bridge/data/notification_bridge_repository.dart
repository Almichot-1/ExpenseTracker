import 'package:expense_tracker/features/notification_bridge/domain/notification_filter_decision.dart';
import 'package:expense_tracker/features/notification_bridge/domain/normalized_notification_event.dart';
import 'package:expense_tracker/features/source_apps/domain/installed_source_app.dart';

class NotificationBridgeHealth {
  const NotificationBridgeHealth({
    required this.isReady,
    required this.statusLabel,
    required this.description,
    required this.isNotificationAccessGranted,
    required this.monitoredSourceCount,
  });

  final bool isReady;
  final String statusLabel;
  final String description;
  final bool isNotificationAccessGranted;
  final int monitoredSourceCount;
}

abstract interface class NotificationBridgeRepository {
  Future<void> startMonitoring();

  Stream<NormalizedNotificationEvent> watchNormalizedNotifications();

  Stream<List<NotificationFilterDecision>> watchRecentFilteringDecisions();

  Future<NotificationBridgeHealth> getBridgeHealth();

  Future<bool> isNotificationAccessGranted();

  Future<void> openNotificationListenerSettings();

  Future<List<InstalledSourceApp>> getInstalledApps();

  void dispose();
}
