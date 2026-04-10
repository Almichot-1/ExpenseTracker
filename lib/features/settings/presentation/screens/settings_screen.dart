import 'package:expense_tracker/app/providers.dart';
import 'package:expense_tracker/app/theme/app_spacing.dart';
import 'package:expense_tracker/app/theme/app_theme_preference.dart';
import 'package:expense_tracker/core/navigation/app_routes.dart';
import 'package:expense_tracker/features/notification_parser/presentation/widgets/parser_diagnostics_panel.dart';
import 'package:expense_tracker/features/source_apps/application/source_app_catalog_controller.dart';
import 'package:expense_tracker/features/source_apps/presentation/widgets/source_app_selection_panel.dart';
import 'package:expense_tracker/shared/widgets/app_card.dart';
import 'package:expense_tracker/shared/widgets/app_screen.dart';
import 'package:expense_tracker/shared/widgets/status_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preferences = ref.watch(appPreferencesProvider).valueOrNull;
    final categories =
        ref.watch(activeCategoriesProvider).valueOrNull ?? const [];
    final bridgeHealth = ref
        .watch(notificationBridgeHealthProvider)
        .valueOrNull;
    final sourceCatalog = ref.watch(sourceAppCatalogControllerProvider);
    final selectedPreference = AppThemePreferenceX.fromStorage(
      preferences?.themePreference,
    );

    return AppScreen(
      title: 'Settings',
      subtitle:
          'Local preferences, monitored source apps, and on-device notification filtering.',
      children: [
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Appearance', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Theme preference is already stored locally in app preferences.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.lg),
              SegmentedButton<AppThemePreference>(
                segments: [
                  for (final preference in AppThemePreference.values)
                    ButtonSegment<AppThemePreference>(
                      value: preference,
                      label: Text(preference.label),
                    ),
                ],
                selected: {selectedPreference},
                onSelectionChanged: (selection) {
                  if (selection.isEmpty) {
                    return;
                  }

                  ref
                      .read(appPreferencesRepositoryProvider)
                      .updateThemePreference(selection.first);
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Setup status',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                children: [
                  StatusBadge(
                    label: preferences?.hasCompletedOnboarding == true
                        ? 'Onboarding complete'
                        : 'Onboarding pending',
                    icon: Icons.flag_rounded,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  StatusBadge(
                    label: '${categories.length} categories',
                    icon: Icons.category_rounded,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  StatusBadge(
                    label: '${sourceCatalog.selectedCount} monitored',
                    icon: Icons.apps_rounded,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                bridgeHealth?.description ??
                    'The notification bridge status will appear after startup settles.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        const SourceAppSelectionPanel(showRecentFilteringDecisions: true),
        const SizedBox(height: AppSpacing.lg),
        const ParserDiagnosticsPanel(),
        const SizedBox(height: AppSpacing.lg),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Privacy and storage',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'This MVP foundation stores data in local SQLite only. There is no backend, sync, or analytics service attached.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Developer-friendly reset',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Replay onboarding to validate the startup routing and setup flow without wiping local data.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.lg),
              OutlinedButton.icon(
                onPressed: () async {
                  await ref
                      .read(appPreferencesRepositoryProvider)
                      .resetOnboarding();
                  if (context.mounted) {
                    context.go(AppRoutes.onboarding);
                  }
                },
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Replay onboarding'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
