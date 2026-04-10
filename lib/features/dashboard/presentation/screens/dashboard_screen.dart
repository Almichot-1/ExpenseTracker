import 'package:expense_tracker/app/providers.dart';
import 'package:expense_tracker/app/theme/app_spacing.dart';
import 'package:expense_tracker/core/navigation/app_routes.dart';
import 'package:expense_tracker/features/categories/presentation/category_visuals.dart';
import 'package:expense_tracker/shared/widgets/app_card.dart';
import 'package:expense_tracker/shared/widgets/app_screen.dart';
import 'package:expense_tracker/shared/widgets/status_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories =
        ref.watch(activeCategoriesProvider).valueOrNull ?? const [];
    final queueItems =
        ref.watch(unclassifiedTransactionsProvider).valueOrNull ?? const [];
    final bridgeHealth = ref
        .watch(notificationBridgeHealthProvider)
        .valueOrNull;

    return AppScreen(
      title: 'Ready to track',
      subtitle:
          'The local foundation is live, and monitored source filtering now gates which notifications are allowed into the bridge.',
      headerTrailing: StatusBadge(
        label: bridgeHealth?.statusLabel ?? 'Preparing',
        icon: Icons.link_rounded,
      ),
      children: [
        Wrap(
          spacing: AppSpacing.md,
          runSpacing: AppSpacing.md,
          children: [
            _DashboardMetric(
              label: 'Categories',
              value: '${categories.length}',
              hint: 'Default presets',
            ),
            _DashboardMetric(
              label: 'Queue',
              value: '${queueItems.length}',
              hint: 'Waiting drafts',
            ),
            const _DashboardMetric(
              label: 'Mode',
              value: 'Local',
              hint: 'Offline first',
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Foundation status',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpacing.lg),
              const _StatusRow(
                icon: Icons.storage_rounded,
                title: 'SQLite foundation is active',
                description:
                    'Transactions, categories, source apps, and preferences are modeled locally.',
              ),
              const SizedBox(height: AppSpacing.md),
              _StatusRow(
                icon: Icons.notifications_outlined,
                title: 'Notification bridge filtering is active',
                description:
                    bridgeHealth?.description ??
                    'Bridge status will appear here after startup completes.',
              ),
              const SizedBox(height: AppSpacing.md),
              const _StatusRow(
                icon: Icons.category_rounded,
                title: 'Category presets seeded',
                description:
                    'Food, Transport, Shopping, Bills, Airtime/Data, Health, Education, Entertainment, and Other.',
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
                'Quick paths',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () => context.go(AppRoutes.unclassifiedQueue),
                      icon: const Icon(Icons.inbox_rounded),
                      label: const Text('Queue'),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => context.go(AppRoutes.history),
                      icon: const Icon(Icons.history_rounded),
                      label: const Text('History'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => context.go(AppRoutes.settings),
                  icon: const Icon(Icons.settings_rounded),
                  label: const Text('Open settings'),
                ),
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
                'Seeded categories',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpacing.lg),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (final category in categories)
                    Chip(
                      avatar: Icon(
                        iconForCategoryName(category.iconName),
                        size: 18,
                        color: colorFromCategoryValue(category.colorValue),
                      ),
                      label: Text(category.name),
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DashboardMetric extends StatelessWidget {
  const _DashboardMetric({
    required this.label,
    required this.value,
    required this.hint,
  });

  final String label;
  final String value;
  final String hint;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: AppSpacing.md),
            Text(value, style: Theme.of(context).textTheme.displaySmall),
            const SizedBox(height: AppSpacing.sm),
            Text(hint, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}

class _StatusRow extends StatelessWidget {
  const _StatusRow({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 22,
          backgroundColor: colorScheme.primaryContainer,
          child: Icon(icon, color: colorScheme.primary),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 4),
              Text(description, style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        ),
      ],
    );
  }
}
