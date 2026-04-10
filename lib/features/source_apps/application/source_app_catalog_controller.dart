import 'dart:async';

import 'package:expense_tracker/app/providers.dart';
import 'package:expense_tracker/core/database/app_database.dart';
import 'package:expense_tracker/features/notification_bridge/domain/notification_filter_decision.dart';
import 'package:expense_tracker/features/source_apps/application/source_app_catalog_state.dart';
import 'package:expense_tracker/features/source_apps/domain/installed_source_app.dart';
import 'package:expense_tracker/features/source_apps/domain/source_app_catalog_item.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final sourceAppCatalogControllerProvider =
    NotifierProvider<SourceAppCatalogController, SourceAppCatalogState>(
      SourceAppCatalogController.new,
    );

class SourceAppCatalogController extends Notifier<SourceAppCatalogState> {
  StreamSubscription<List<SourceApp>>? _sourceAppsSubscription;
  StreamSubscription<List<NotificationFilterDecision>>?
  _filterDecisionsSubscription;
  List<InstalledSourceApp> _installedApps = const <InstalledSourceApp>[];
  List<SourceApp> _persistedApps = const <SourceApp>[];
  bool _isInitialized = false;

  @override
  SourceAppCatalogState build() {
    ref.onDispose(() {
      unawaited(_sourceAppsSubscription?.cancel());
      unawaited(_filterDecisionsSubscription?.cancel());
    });

    if (!_isInitialized) {
      _isInitialized = true;
      _sourceAppsSubscription = ref
          .read(sourceAppRepositoryProvider)
          .watchSourceApps()
          .listen(_onPersistedAppsUpdated);
      _filterDecisionsSubscription = ref
          .read(notificationBridgeRepositoryProvider)
          .watchRecentFilteringDecisions()
          .listen((decisions) {
            state = state.copyWith(recentDecisions: decisions);
          });
      Future<void>.microtask(() => _initialize());
    }

    return const SourceAppCatalogState();
  }

  Future<void> _initialize() async {
    await refreshCatalog();
    await refreshPermissionStatus();
  }

  Future<void> refreshCatalog() async {
    state = state.copyWith(isRefreshing: true, errorMessage: null);

    try {
      final installedApps = await ref
          .read(notificationBridgeRepositoryProvider)
          .getInstalledApps();
      _installedApps = installedApps;
      await ref
          .read(sourceAppRepositoryProvider)
          .syncInstalledApps(installedApps);
      _rebuildState();
    } catch (error, stackTrace) {
      if (kDebugMode) {
        debugPrint('Failed to load installed apps: $error\n$stackTrace');
      }

      state = state.copyWith(
        isLoading: false,
        isRefreshing: false,
        errorMessage:
            'Unable to load installed apps right now. Please try again.',
      );
    }
  }

  Future<void> refreshPermissionStatus() async {
    try {
      final isGranted = await ref
          .read(notificationBridgeRepositoryProvider)
          .isNotificationAccessGranted();
      state = state.copyWith(
        isNotificationAccessGranted: isGranted,
        errorMessage: null,
      );
    } catch (error, stackTrace) {
      if (kDebugMode) {
        debugPrint(
          'Failed to refresh notification access state: $error\n$stackTrace',
        );
      }

      state = state.copyWith(
        isNotificationAccessGranted: false,
        errorMessage:
            'Unable to verify notification access right now. You can still choose apps.',
      );
    }
  }

  Future<void> openNotificationListenerSettings() {
    return ref
        .read(notificationBridgeRepositoryProvider)
        .openNotificationListenerSettings();
  }

  Future<void> toggleSourceApp(SourceAppCatalogItem item) async {
    if (!item.canEnable && !item.isEnabled) {
      return;
    }

    final match = _persistedApps.where(
      (app) => app.packageName == item.packageName,
    );
    final persisted = match.isNotEmpty
        ? match.first
        : SourceApp(
            id: 0,
            packageName: item.packageName,
            displayName: item.displayName,
            isEnabled: item.isEnabled,
            isSupported: item.isLikelyFinanceApp,
            lastSeenAt: item.lastSeenAt,
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          );

    final nextEnabled = !item.isEnabled;
    await ref
        .read(sourceAppRepositoryProvider)
        .setSourceEnabled(sourceApp: persisted, isEnabled: nextEnabled);
    await ref
        .read(appPreferencesRepositoryProvider)
        .markMonitoredAppsConfigured();
  }

  void _onPersistedAppsUpdated(List<SourceApp> sourceApps) {
    _persistedApps = sourceApps;
    _rebuildState();
  }

  void _rebuildState() {
    final persistedByPackage = {
      for (final sourceApp in _persistedApps) sourceApp.packageName: sourceApp,
    };

    final mergedItems = <SourceAppCatalogItem>[];

    for (final installedApp in _installedApps) {
      final persisted = persistedByPackage.remove(installedApp.packageName);
      mergedItems.add(
        SourceAppCatalogItem(
          packageName: installedApp.packageName,
          displayName: persisted?.displayName ?? installedApp.displayName,
          isEnabled: persisted?.isEnabled ?? false,
          isLikelyFinanceApp:
              persisted?.isSupported ?? installedApp.isLikelyFinanceApp,
          isInstalled: true,
          isSystemApp: installedApp.isSystemApp,
          iconBytes: installedApp.iconBytes,
          lastSeenAt: persisted?.lastSeenAt,
        ),
      );
    }

    for (final persisted in persistedByPackage.values) {
      mergedItems.add(
        SourceAppCatalogItem(
          packageName: persisted.packageName,
          displayName: persisted.displayName,
          isEnabled: persisted.isEnabled,
          isLikelyFinanceApp: persisted.isSupported,
          isInstalled: false,
          isSystemApp: false,
          iconBytes: null,
          lastSeenAt: persisted.lastSeenAt,
        ),
      );
    }

    mergedItems.sort((left, right) {
      if (left.isEnabled != right.isEnabled) {
        return left.isEnabled ? -1 : 1;
      }
      if (left.isLikelyFinanceApp != right.isLikelyFinanceApp) {
        return left.isLikelyFinanceApp ? -1 : 1;
      }
      if (left.isInstalled != right.isInstalled) {
        return left.isInstalled ? -1 : 1;
      }
      return left.displayName.toLowerCase().compareTo(
        right.displayName.toLowerCase(),
      );
    });

    state = state.copyWith(
      isLoading: false,
      isRefreshing: false,
      items: List<SourceAppCatalogItem>.unmodifiable(mergedItems),
    );
  }
}
