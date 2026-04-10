import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/platform_notification_bridge.dart';
import '../domain/notification_bridge.dart';

final notificationBridgeProvider = Provider<NotificationBridge>(
  (ref) => const PlatformNotificationBridge(),
);
