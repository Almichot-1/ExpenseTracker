import 'dart:async';

import 'package:drift/native.dart';
import 'package:expense_tracker/core/database/app_database.dart';
import 'package:expense_tracker/features/notification_bridge/data/platform_notification_bridge_client.dart';
import 'package:expense_tracker/features/notification_bridge/data/platform_notification_bridge_repository.dart';
import 'package:expense_tracker/features/notification_bridge/domain/notification_filter_decision.dart';
import 'package:expense_tracker/features/notification_bridge/domain/normalized_notification_event.dart';
import 'package:expense_tracker/features/source_apps/data/source_app_repository.dart';
import 'package:expense_tracker/features/source_apps/domain/installed_source_app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('allows only notifications from enabled source apps', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    final sourceAppRepository = SourceAppRepository(database);
    final client = _FakePlatformNotificationBridgeClient();
    client.installedApps = const [
      InstalledSourceApp(
        packageName: 'com.bank.app',
        displayName: 'Bank App',
        isLikelyFinanceApp: true,
        isSystemApp: false,
      ),
    ];
    final repository = PlatformNotificationBridgeRepository(
      client: client,
      sourceAppRepository: sourceAppRepository,
    );

    addTearDown(database.close);
    addTearDown(repository.dispose);
    addTearDown(client.dispose);

    await sourceAppRepository.syncInstalledApps(client.installedApps);
    final sourceApp = (await database.getSourceApps()).single;
    await sourceAppRepository.setSourceEnabled(
      sourceApp: sourceApp,
      isEnabled: true,
    );

    await repository.startMonitoring();

    final acceptedNotificationFuture = repository
        .watchNormalizedNotifications()
        .first;
    final decisionsFuture = repository
        .watchRecentFilteringDecisions()
        .firstWhere((decisions) => decisions.length >= 2);

    client.emit(
      const NormalizedNotificationEvent(
        payloadVersion: 1,
        notificationKey: 'bank|1',
        packageName: 'com.bank.app',
        appLabel: 'Bank App',
        title: 'Card purchase',
        text: 'Spent 100',
        subText: null,
        postTime: 1710000000000,
        isOngoing: false,
        channelId: 'transactions',
        tag: 'txn',
        extras: {},
      ),
    );
    client.emit(
      const NormalizedNotificationEvent(
        payloadVersion: 1,
        notificationKey: 'chat|1',
        packageName: 'com.chat.app',
        appLabel: 'Chat App',
        title: 'Hello',
        text: 'World',
        subText: null,
        postTime: 1710000001000,
        isOngoing: false,
        channelId: 'messages',
        tag: null,
        extras: {},
      ),
    );

    final acceptedNotification = await acceptedNotificationFuture;
    final decisions = await decisionsFuture;

    expect(acceptedNotification.packageName, 'com.bank.app');
    expect(
      decisions.any(
        (decision) =>
            decision.packageName == 'com.bank.app' &&
            decision.outcome == NotificationFilterOutcome.accepted,
      ),
      isTrue,
    );
    expect(
      decisions.any(
        (decision) =>
            decision.packageName == 'com.chat.app' &&
            decision.reason == NotificationFilterReason.unmonitoredSource,
      ),
      isTrue,
    );
  });

  test('rejects unsupported payload versions predictably', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    final client = _FakePlatformNotificationBridgeClient();
    final repository = PlatformNotificationBridgeRepository(
      client: client,
      sourceAppRepository: SourceAppRepository(database),
    );

    addTearDown(database.close);
    addTearDown(repository.dispose);
    addTearDown(client.dispose);
    await repository.startMonitoring();
    final decisionsFuture = repository
        .watchRecentFilteringDecisions()
        .firstWhere((decisions) => decisions.isNotEmpty);

    client.emit(
      const NormalizedNotificationEvent(
        payloadVersion: 99,
        notificationKey: 'bank|unsupported',
        packageName: 'com.bank.app',
        appLabel: 'Bank App',
        title: null,
        text: null,
        subText: null,
        postTime: 1710000002000,
        isOngoing: false,
        channelId: null,
        tag: null,
        extras: {},
      ),
    );

    final decisions = await decisionsFuture;
    expect(
      decisions.first.reason,
      NotificationFilterReason.unsupportedPayloadVersion,
    );
  });
}

class _FakePlatformNotificationBridgeClient
    extends PlatformNotificationBridgeClient {
  _FakePlatformNotificationBridgeClient();

  List<InstalledSourceApp> installedApps = const <InstalledSourceApp>[];
  final StreamController<NormalizedNotificationEvent> _controller =
      StreamController<NormalizedNotificationEvent>.broadcast(sync: true);

  @override
  Future<List<InstalledSourceApp>> getInstalledApps() async => installedApps;

  @override
  Future<bool> isNotificationAccessGranted() async => true;

  @override
  Future<void> openNotificationListenerSettings() async {}

  @override
  Stream<NormalizedNotificationEvent> watchNormalizedNotifications() =>
      _controller.stream;

  void emit(NormalizedNotificationEvent event) {
    _controller.add(event);
  }

  Future<void> dispose() async {
    await _controller.close();
  }
}
