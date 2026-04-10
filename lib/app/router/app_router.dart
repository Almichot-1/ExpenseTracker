import 'package:expense_tracker/app/providers.dart';
import 'package:expense_tracker/app/widgets/app_shell.dart';
import 'package:expense_tracker/app/widgets/app_splash_screen.dart';
import 'package:expense_tracker/core/navigation/app_routes.dart';
import 'package:expense_tracker/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:expense_tracker/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:expense_tracker/features/settings/presentation/screens/settings_screen.dart';
import 'package:expense_tracker/features/transactions/presentation/screens/history_screen.dart';
import 'package:expense_tracker/features/transactions/presentation/screens/transaction_detail_screen.dart';
import 'package:expense_tracker/features/transactions/presentation/screens/unclassified_queue_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final startupCoordinator = ref.read(appStartupCoordinatorProvider);

  return GoRouter(
    initialLocation: AppRoutes.launch,
    refreshListenable: startupCoordinator,
    routes: [
      GoRoute(
        path: AppRoutes.launch,
        builder: (context, state) {
          return const AppSplashScreen();
        },
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) {
          return const OnboardingScreen();
        },
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.dashboard,
                builder: (context, state) {
                  return const DashboardScreen();
                },
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.history,
                builder: (context, state) {
                  return const HistoryScreen();
                },
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.unclassifiedQueue,
                builder: (context, state) {
                  return const UnclassifiedQueueScreen();
                },
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.settings,
                builder: (context, state) {
                  return const SettingsScreen();
                },
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.transactionDetail,
        builder: (context, state) {
          final transactionId =
              int.tryParse(state.pathParameters['transactionId'] ?? '') ?? 0;
          return TransactionDetailScreen(transactionId: transactionId);
        },
      ),
    ],
    redirect: (context, state) {
      final launchState = startupCoordinator.state;
      final location = state.uri.path;

      if (launchState.isLoading || launchState.isFailure) {
        return location == AppRoutes.launch ? null : AppRoutes.launch;
      }

      if (launchState.requiresOnboarding) {
        return location == AppRoutes.onboarding ? null : AppRoutes.onboarding;
      }

      if (location == AppRoutes.launch || location == AppRoutes.onboarding) {
        return AppRoutes.dashboard;
      }

      return null;
    },
  );
});
