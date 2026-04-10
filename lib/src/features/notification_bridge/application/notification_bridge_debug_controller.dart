import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/models/normalized_notification.dart';
import '../domain/notification_bridge.dart';
import 'notification_bridge_debug_state.dart';
import 'notification_bridge_providers.dart';

final notificationBridgeDebugControllerProvider =
    NotifierProvider.autoDispose<
      NotificationBridgeDebugController,
      NotificationBridgeDebugState
    >(NotificationBridgeDebugController.new);

class NotificationBridgeDebugController
    extends AutoDisposeNotifier<NotificationBridgeDebugState> {
  StreamSubscription<NormalizedNotification>? _subscription;
  bool _isInitialized = false;

  NotificationBridge get _bridge => ref.read(notificationBridgeProvider);

  @override
  NotificationBridgeDebugState build() {
    ref.onDispose(() {
      final subscription = _subscription;
      if (subscription != null) {
        unawaited(subscription.cancel());
      }
    });

    if (!_isInitialized) {
      _isInitialized = true;
      unawaited(_initialize());
    }

    return const NotificationBridgeDebugState();
  }

  Future<void> _initialize() async {
    await refreshPermissionStatus();

    _subscription ??= _bridge.watchNotifications().listen(
      _onNotificationReceived,
      onError: _onNotificationError,
    );

    state = state.copyWith(isListening: true);
  }

  Future<void> refreshPermissionStatus() async {
    try {
      final granted = await _bridge.isNotificationAccessGranted();
      state = state.copyWith(
        isPermissionResolved: true,
        isPermissionGranted: granted,
        lastErrorMessage: null,
      );
    } catch (error, stackTrace) {
      if (kDebugMode) {
        debugPrint(
          'Failed to read notification access status: $error\n$stackTrace',
        );
      }

      state = state.copyWith(
        isPermissionResolved: true,
        isPermissionGranted: false,
        lastErrorMessage:
            'Unable to verify notification access right now. Please try again.',
      );
    }
  }

  Future<void> openNotificationListenerSettings() async {
    state = state.copyWith(isOpeningSettings: true, lastErrorMessage: null);

    try {
      await _bridge.openNotificationListenerSettings();
    } catch (error, stackTrace) {
      if (kDebugMode) {
        debugPrint('Failed to open notification settings: $error\n$stackTrace');
      }

      state = state.copyWith(
        lastErrorMessage:
            'Could not open Android notification settings from the app.',
      );
    } finally {
      state = state.copyWith(isOpeningSettings: false);
    }
  }

  void _onNotificationReceived(NormalizedNotification notification) {
    final updatedEvents = [notification, ...state.recentEvents];
    state = state.copyWith(
      recentEvents: updatedEvents.take(25).toList(growable: false),
      lastErrorMessage: null,
    );
  }

  void _onNotificationError(Object error, StackTrace stackTrace) {
    if (kDebugMode) {
      debugPrint('Notification stream error: $error\n$stackTrace');
    }

    state = state.copyWith(
      lastErrorMessage:
          'Notification event streaming was interrupted. Toggle access and try again.',
    );
  }
}
