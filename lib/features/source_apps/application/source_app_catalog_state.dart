import 'package:expense_tracker/features/notification_bridge/domain/notification_filter_decision.dart';
import 'package:expense_tracker/features/source_apps/domain/source_app_catalog_item.dart';
import 'package:flutter/foundation.dart';

@immutable
class SourceAppCatalogState {
  const SourceAppCatalogState({
    this.isLoading = true,
    this.isRefreshing = false,
    this.isNotificationAccessGranted = false,
    this.items = const <SourceAppCatalogItem>[],
    this.recentDecisions = const <NotificationFilterDecision>[],
    this.errorMessage,
  });

  final bool isLoading;
  final bool isRefreshing;
  final bool isNotificationAccessGranted;
  final List<SourceAppCatalogItem> items;
  final List<NotificationFilterDecision> recentDecisions;
  final String? errorMessage;

  int get selectedCount => items.where((item) => item.isEnabled).length;

  bool get hasLikelyFinanceApps =>
      items.any((item) => item.isInstalled && item.isLikelyFinanceApp);

  SourceAppCatalogState copyWith({
    bool? isLoading,
    bool? isRefreshing,
    bool? isNotificationAccessGranted,
    List<SourceAppCatalogItem>? items,
    List<NotificationFilterDecision>? recentDecisions,
    Object? errorMessage = _sentinel,
  }) {
    return SourceAppCatalogState(
      isLoading: isLoading ?? this.isLoading,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      isNotificationAccessGranted:
          isNotificationAccessGranted ?? this.isNotificationAccessGranted,
      items: items ?? this.items,
      recentDecisions: recentDecisions ?? this.recentDecisions,
      errorMessage: identical(errorMessage, _sentinel)
          ? this.errorMessage
          : errorMessage as String?,
    );
  }

  static const Object _sentinel = Object();
}
