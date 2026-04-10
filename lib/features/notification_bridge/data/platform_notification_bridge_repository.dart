import 'dart:async';

import 'package:expense_tracker/features/notification_bridge/data/notification_bridge_repository.dart';
import 'package:expense_tracker/features/notification_bridge/data/platform_notification_bridge_client.dart';
import 'package:expense_tracker/features/notification_bridge/domain/notification_filter_decision.dart';
import 'package:expense_tracker/features/notification_bridge/domain/normalized_notification_event.dart';
import 'package:expense_tracker/features/source_apps/data/source_app_repository.dart';
import 'package:expense_tracker/features/source_apps/domain/installed_source_app.dart';

class PlatformNotificationBridgeRepository
    implements NotificationBridgeRepository {
  PlatformNotificationBridgeRepository({
    required PlatformNotificationBridgeClient client,
    required SourceAppRepository sourceAppRepository,
  }) : _client = client,
       _sourceAppRepository = sourceAppRepository;

  static const int _maxRecentDecisions = 20;

  final PlatformNotificationBridgeClient _client;
  final SourceAppRepository _sourceAppRepository;
  final StreamController<NormalizedNotificationEvent> _acceptedNotifications =
      StreamController<NormalizedNotificationEvent>.broadcast();

  late final StreamController<List<NotificationFilterDecision>>
  _recentDecisionsController =
      StreamController<List<NotificationFilterDecision>>.broadcast(
        onListen: () {
          if (_recentDecisions.isNotEmpty) {
            _recentDecisionsController.add(
              List<NotificationFilterDecision>.unmodifiable(_recentDecisions),
            );
          }
        },
      );

  StreamSubscription<Set<String>>? _enabledPackagesSubscription;
  StreamSubscription<NormalizedNotificationEvent>? _eventSubscription;
  final List<NotificationFilterDecision> _recentDecisions =
      <NotificationFilterDecision>[];
  Set<String> _enabledPackages = const <String>{};
  bool _isMonitoringStarted = false;

  @override
  Future<void> startMonitoring() async {
    if (_isMonitoringStarted) {
      return;
    }

    _enabledPackages = await _sourceAppRepository.getEnabledPackageNames();
    _enabledPackagesSubscription = _sourceAppRepository
        .watchEnabledPackageNames()
        .listen((packages) {
          _enabledPackages = packages;
        });

    _eventSubscription = _client.watchNormalizedNotifications().listen(
      _handleNormalizedNotification,
      onError: _handlePlatformError,
    );
    _isMonitoringStarted = true;
  }

  @override
  Stream<NormalizedNotificationEvent> watchNormalizedNotifications() {
    return _acceptedNotifications.stream;
  }

  @override
  Stream<List<NotificationFilterDecision>> watchRecentFilteringDecisions() {
    return _recentDecisionsController.stream;
  }

  @override
  Future<NotificationBridgeHealth> getBridgeHealth() async {
    final isAccessGranted = await isNotificationAccessGranted();
    final monitoredSourceCount = await _sourceAppRepository.countEnabled();

    if (!isAccessGranted) {
      return NotificationBridgeHealth(
        isReady: false,
        statusLabel: 'Access off',
        description:
            'Enable Android notification access to monitor selected finance apps.',
        isNotificationAccessGranted: false,
        monitoredSourceCount: monitoredSourceCount,
      );
    }

    if (monitoredSourceCount == 0) {
      return NotificationBridgeHealth(
        isReady: false,
        statusLabel: 'Select apps',
        description:
            'Choose one or more monitored source apps so only trusted packages are processed.',
        isNotificationAccessGranted: true,
        monitoredSourceCount: 0,
      );
    }

    return NotificationBridgeHealth(
      isReady: true,
      statusLabel: 'Monitoring',
      description:
          'Only notifications from your selected source apps are allowed through the normalized bridge.',
      isNotificationAccessGranted: true,
      monitoredSourceCount: monitoredSourceCount,
    );
  }

  @override
  Future<bool> isNotificationAccessGranted() {
    return _client.isNotificationAccessGranted();
  }

  @override
  Future<void> openNotificationListenerSettings() {
    return _client.openNotificationListenerSettings();
  }

  @override
  Future<List<InstalledSourceApp>> getInstalledApps() {
    return _client.getInstalledApps();
  }

  @override
  void dispose() {
    unawaited(_enabledPackagesSubscription?.cancel());
    unawaited(_eventSubscription?.cancel());
    unawaited(_acceptedNotifications.close());
    unawaited(_recentDecisionsController.close());
  }

  Future<void> _handleNormalizedNotification(
    NormalizedNotificationEvent event,
  ) async {
    if (event.packageName.isNotEmpty) {
      unawaited(
        _sourceAppRepository.markSeen(
          packageName: event.packageName,
          displayName: event.appLabel,
          seenAt: event.postedAt,
        ),
      );
    }

    final decision = _evaluate(event);
    _publishDecision(decision);

    if (decision.outcome == NotificationFilterOutcome.accepted) {
      _acceptedNotifications.add(event);
    }
  }

  void _handlePlatformError(Object error, StackTrace stackTrace) {
    final decision = NotificationFilterDecision(
      packageName: 'bridge',
      appLabel: 'Notification bridge',
      outcome: NotificationFilterOutcome.ignored,
      reason: NotificationFilterReason.malformedPayload,
      evaluatedAt: DateTime.now(),
    );
    _publishDecision(decision);
  }

  NotificationFilterDecision _evaluate(NormalizedNotificationEvent event) {
    if (!event.isPayloadVersionSupported) {
      return NotificationFilterDecision(
        packageName: event.packageName,
        appLabel: event.appLabel,
        outcome: NotificationFilterOutcome.ignored,
        reason: NotificationFilterReason.unsupportedPayloadVersion,
        evaluatedAt: DateTime.now(),
      );
    }

    if (event.packageName.isEmpty ||
        !_enabledPackages.contains(event.packageName)) {
      return NotificationFilterDecision(
        packageName: event.packageName,
        appLabel: event.appLabel,
        outcome: NotificationFilterOutcome.ignored,
        reason: NotificationFilterReason.unmonitoredSource,
        evaluatedAt: DateTime.now(),
      );
    }

    return NotificationFilterDecision(
      packageName: event.packageName,
      appLabel: event.appLabel,
      outcome: NotificationFilterOutcome.accepted,
      reason: NotificationFilterReason.accepted,
      evaluatedAt: DateTime.now(),
    );
  }

  void _publishDecision(NotificationFilterDecision decision) {
    _recentDecisions.insert(0, decision);
    if (_recentDecisions.length > _maxRecentDecisions) {
      _recentDecisions.removeRange(
        _maxRecentDecisions,
        _recentDecisions.length,
      );
    }

    if (!_recentDecisionsController.isClosed) {
      _recentDecisionsController.add(
        List<NotificationFilterDecision>.unmodifiable(_recentDecisions),
      );
    }
  }
}
