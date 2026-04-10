import 'package:expense_tracker/app/providers.dart';
import 'package:expense_tracker/core/navigation/app_routes.dart';
import 'package:expense_tracker/app/router/app_router.dart';
import 'package:expense_tracker/app/theme/app_theme.dart';
import 'package:expense_tracker/features/draft_reminders/domain/draft_reminder_tap.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ExpenseTrackerApp extends ConsumerStatefulWidget {
  const ExpenseTrackerApp({super.key});

  @override
  ConsumerState<ExpenseTrackerApp> createState() => _ExpenseTrackerAppState();
}

class _ExpenseTrackerAppState extends ConsumerState<ExpenseTrackerApp> {
  ProviderSubscription<AsyncValue<DraftReminderTap>>? _draftReminderTapSubscription;

  @override
  void initState() {
    super.initState();

    _draftReminderTapSubscription = ref.listenManual(
      draftReminderTapProvider,
      (_, next) {
        next.whenData((tap) async {
          await ref.read(transactionRepositoryProvider).markReminderOpened(
            tap.transactionId,
          );
          ref.read(appRouterProvider).go(
            AppRoutes.transactionDetailPath(tap.transactionId),
          );
        });
      },
    );
  }

  @override
  void dispose() {
    _draftReminderTapSubscription?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(notificationBridgeBootstrapProvider);
    ref.watch(transactionIngestionBootstrapProvider);
    ref.watch(notificationParserBootstrapProvider);
    final router = ref.watch(appRouterProvider);
    final themeMode = ref.watch(appThemeModeProvider);

    return MaterialApp.router(
      title: 'Expense Tracker',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      routerConfig: router,
    );
  }
}
