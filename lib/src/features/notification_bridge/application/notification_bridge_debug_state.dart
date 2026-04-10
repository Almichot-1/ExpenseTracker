import 'package:flutter/foundation.dart';

import '../domain/models/normalized_notification.dart';

@immutable
class NotificationBridgeDebugState {
  const NotificationBridgeDebugState({
    this.isPermissionResolved = false,
    this.isPermissionGranted = false,
    this.isListening = false,
    this.isOpeningSettings = false,
    this.recentEvents = const <NormalizedNotification>[],
    this.lastErrorMessage,
  });

  final bool isPermissionResolved;
  final bool isPermissionGranted;
  final bool isListening;
  final bool isOpeningSettings;
  final List<NormalizedNotification> recentEvents;
  final String? lastErrorMessage;

  static const Object _noValue = Object();

  NotificationBridgeDebugState copyWith({
    bool? isPermissionResolved,
    bool? isPermissionGranted,
    bool? isListening,
    bool? isOpeningSettings,
    List<NormalizedNotification>? recentEvents,
    Object? lastErrorMessage = _noValue,
  }) {
    return NotificationBridgeDebugState(
      isPermissionResolved: isPermissionResolved ?? this.isPermissionResolved,
      isPermissionGranted: isPermissionGranted ?? this.isPermissionGranted,
      isListening: isListening ?? this.isListening,
      isOpeningSettings: isOpeningSettings ?? this.isOpeningSettings,
      recentEvents: recentEvents ?? this.recentEvents,
      lastErrorMessage: identical(lastErrorMessage, _noValue)
          ? this.lastErrorMessage
          : lastErrorMessage as String?,
    );
  }
}
