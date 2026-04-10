import 'dart:async';

import 'package:expense_tracker/app/bootstrap/app_startup_coordinator.dart';
import 'package:expense_tracker/app/theme/app_theme_preference.dart';
import 'package:expense_tracker/core/database/app_database.dart';
import 'package:expense_tracker/core/database/seed/database_seeder.dart';
import 'package:expense_tracker/features/categories/data/category_repository.dart';
import 'package:expense_tracker/features/dashboard/data/dashboard_repository.dart';
import 'package:expense_tracker/features/dashboard/domain/dashboard_summary.dart';
import 'package:expense_tracker/features/draft_reminders/data/draft_reminder_repository.dart';
import 'package:expense_tracker/features/draft_reminders/data/platform_draft_reminder_client.dart';
import 'package:expense_tracker/features/draft_reminders/data/platform_draft_reminder_repository.dart';
import 'package:expense_tracker/features/draft_reminders/domain/draft_reminder_tap.dart';
import 'package:expense_tracker/features/notification_bridge/data/notification_bridge_repository.dart';
import 'package:expense_tracker/features/notification_bridge/data/platform_notification_bridge_client.dart';
import 'package:expense_tracker/features/notification_bridge/data/platform_notification_bridge_repository.dart';
import 'package:expense_tracker/features/notification_parser/data/live_notification_parser_repository.dart';
import 'package:expense_tracker/features/notification_parser/data/notification_parser_repository.dart';
import 'package:expense_tracker/features/notification_parser/domain/parsed_notification_result.dart';
import 'package:expense_tracker/features/settings/data/app_preferences_repository.dart';
import 'package:expense_tracker/features/source_apps/data/source_app_repository.dart';
import 'package:expense_tracker/features/transactions/application/transaction_history_controller.dart';
import 'package:expense_tracker/features/transactions/data/transaction_ingestion_repository.dart';
import 'package:expense_tracker/features/transactions/data/transaction_history_repository.dart';
import 'package:expense_tracker/features/transactions/data/transaction_repository.dart';
import 'package:expense_tracker/features/transactions/domain/transaction_history_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
});

final databaseSeederProvider = Provider<DatabaseSeeder>((ref) {
  return DatabaseSeeder(ref.watch(appDatabaseProvider));
});

final categoryRepositoryProvider = Provider<CategoryRepository>((ref) {
  return CategoryRepository(ref.watch(appDatabaseProvider));
});

final appPreferencesRepositoryProvider = Provider<AppPreferencesRepository>((
  ref,
) {
  return AppPreferencesRepository(ref.watch(appDatabaseProvider));
});

final sourceAppRepositoryProvider = Provider<SourceAppRepository>((ref) {
  return SourceAppRepository(ref.watch(appDatabaseProvider));
});

final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  return DashboardRepository(ref.watch(appDatabaseProvider));
});

final transactionRepositoryProvider = Provider<TransactionRepository>((ref) {
  return TransactionRepository(ref.watch(appDatabaseProvider));
});

final transactionHistoryRepositoryProvider =
    Provider<TransactionHistoryRepository>((ref) {
      return TransactionHistoryRepository(ref.watch(appDatabaseProvider));
    });

final draftReminderRepositoryProvider = Provider<DraftReminderRepository>((
  ref,
) {
  final repository = PlatformDraftReminderRepository(
    client: PlatformDraftReminderClient(),
  );
  ref.onDispose(repository.dispose);
  return repository;
});

final notificationBridgeRepositoryProvider =
    Provider<NotificationBridgeRepository>((ref) {
      final repository = PlatformNotificationBridgeRepository(
        client: PlatformNotificationBridgeClient(),
        sourceAppRepository: ref.watch(sourceAppRepositoryProvider),
      );
      ref.onDispose(repository.dispose);
      return repository;
    });

final notificationBridgeBootstrapProvider = Provider<void>((ref) {
  final repository = ref.watch(notificationBridgeRepositoryProvider);
  unawaited(repository.startMonitoring());
});

final notificationParserRepositoryProvider =
    Provider<NotificationParserRepository>((ref) {
      final repository = LiveNotificationParserRepository(
        notificationBridgeRepository: ref.watch(
          notificationBridgeRepositoryProvider,
        ),
        sourceAppRepository: ref.watch(sourceAppRepositoryProvider),
        transactionRepository: ref.watch(transactionRepositoryProvider),
      );
      ref.onDispose(repository.dispose);
      return repository;
    });

final notificationParserBootstrapProvider = Provider<void>((ref) {
  final repository = ref.watch(notificationParserRepositoryProvider);
  unawaited(repository.start());
});

final transactionIngestionRepositoryProvider =
    Provider<TransactionIngestionRepository>((ref) {
      final repository = LiveTransactionIngestionRepository(
        notificationParserRepository: ref.watch(
          notificationParserRepositoryProvider,
        ),
        transactionRepository: ref.watch(transactionRepositoryProvider),
        draftReminderRepository: ref.watch(draftReminderRepositoryProvider),
      );
      ref.onDispose(repository.dispose);
      return repository;
    });

final transactionIngestionBootstrapProvider = Provider<void>((ref) {
  final repository = ref.watch(transactionIngestionRepositoryProvider);
  unawaited(repository.start());
});

final appPreferencesProvider = StreamProvider<AppPreference?>((ref) {
  return ref.watch(appPreferencesRepositoryProvider).watchPreferences();
});

final activeCategoriesProvider = StreamProvider<List<Category>>((ref) {
  return ref.watch(categoryRepositoryProvider).watchActiveCategories();
});

final sourceAppsProvider = StreamProvider<List<SourceApp>>((ref) {
  return ref.watch(sourceAppRepositoryProvider).watchSourceApps();
});

final dashboardTotalsProvider = StreamProvider<DashboardTotals>((ref) {
  return ref.watch(dashboardRepositoryProvider).watchDashboardTotals();
});

final recentSpendingProvider = StreamProvider<List<RecentSpendingItem>>((ref) {
  return ref.watch(dashboardRepositoryProvider).watchRecentSpending();
});

final topCategorySummariesProvider = StreamProvider<List<TopCategorySummary>>((
  ref,
) {
  return ref.watch(dashboardRepositoryProvider).watchTopCategories();
});

final allTransactionsProvider = StreamProvider<List<Transaction>>((ref) {
  return ref.watch(transactionRepositoryProvider).watchActiveTransactions();
});

final reviewedTransactionsProvider = StreamProvider<List<Transaction>>((ref) {
  return ref.watch(transactionRepositoryProvider).watchReviewedTransactions();
});

final unclassifiedTransactionsProvider = StreamProvider<List<Transaction>>((
  ref,
) {
  return ref
      .watch(transactionRepositoryProvider)
      .watchUnclassifiedTransactions();
});

final transactionByIdProvider = FutureProvider.family<Transaction?, int>((
  ref,
  transactionId,
) {
  return ref.watch(transactionRepositoryProvider).fetchById(transactionId);
});

final filteredHistoryTransactionsProvider =
    StreamProvider.autoDispose<List<TransactionHistoryItem>>((ref) {
      final filter = ref.watch(transactionHistoryControllerProvider);
      return ref
          .watch(transactionHistoryRepositoryProvider)
          .watchTransactions(filter);
    });

final notificationBridgeHealthProvider =
    FutureProvider<NotificationBridgeHealth>((ref) {
      return ref.watch(notificationBridgeRepositoryProvider).getBridgeHealth();
    });

final recentParsedNotificationsProvider =
    StreamProvider<List<ParsedNotificationResult>>((ref) {
      return ref
          .watch(notificationParserRepositoryProvider)
          .watchRecentResults();
    });

final draftReminderTapProvider = StreamProvider<DraftReminderTap>((ref) {
  return ref.watch(draftReminderRepositoryProvider).watchReminderTaps();
});

final appThemeModeProvider = Provider<ThemeMode>((ref) {
  final preferences = ref.watch(appPreferencesProvider).valueOrNull;
  final themePreference = AppThemePreferenceX.fromStorage(
    preferences?.themePreference,
  );
  return themePreference.themeMode;
});

final appStartupCoordinatorProvider =
    ChangeNotifierProvider<AppStartupCoordinator>((ref) {
      return AppStartupCoordinator(
        seeder: ref.watch(databaseSeederProvider),
        appPreferencesRepository: ref.watch(appPreferencesRepositoryProvider),
      );
    });
