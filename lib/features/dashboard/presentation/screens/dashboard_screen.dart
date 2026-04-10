import 'package:expense_tracker/app/providers.dart';
import 'package:expense_tracker/app/theme/app_spacing.dart';
import 'package:expense_tracker/core/navigation/app_routes.dart';
import 'package:expense_tracker/core/utils/formatters.dart';
import 'package:expense_tracker/features/categories/presentation/category_visuals.dart';
import 'package:expense_tracker/features/dashboard/domain/dashboard_summary.dart';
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
    final totalsAsync = ref.watch(dashboardTotalsProvider);
    final recentAsync = ref.watch(recentSpendingProvider);
    final topCategoriesAsync = ref.watch(topCategorySummariesProvider);
    final bridgeHealth = ref
        .watch(notificationBridgeHealthProvider)
        .valueOrNull;
    final totals = totalsAsync.valueOrNull;
    final recentItems = recentAsync.valueOrNull ?? const <RecentSpendingItem>[];
    final topCategories =
        topCategoriesAsync.valueOrNull ?? const <TopCategorySummary>[];

    return AppScreen(
      title: 'Spending overview',
      subtitle:
          'A quick read on what you have already reviewed and saved on this device.',
      headerTrailing: StatusBadge(
        label: totals == null
            ? 'Loading'
            : totals.unclassifiedCount > 0
            ? '${totals.unclassifiedCount} in queue'
            : 'Up to date',
        icon: totals != null && totals.unclassifiedCount > 0
            ? Icons.inbox_rounded
            : Icons.task_alt_rounded,
      ),
      children: [
        _HeroCard(
          totals: totals,
          bridgeDescription:
              bridgeHealth?.description ??
              'Your spending summary updates from locally stored transactions only.',
        ),
        const SizedBox(height: AppSpacing.lg),
        _MetricGrid(totals: totals),
        const SizedBox(height: AppSpacing.lg),
        _SectionHeader(
          title: 'Recent spending',
          actionLabel: 'Open history',
          onPressed: () => context.go(AppRoutes.history),
        ),
        const SizedBox(height: AppSpacing.md),
        _RecentSpendingSection(
          isLoading: recentAsync.isLoading && recentItems.isEmpty,
          items: recentItems,
        ),
        const SizedBox(height: AppSpacing.lg),
        _SectionHeader(
          title: 'Top categories',
          actionLabel:
              totals?.unclassifiedCount != null &&
                  (totals?.unclassifiedCount ?? 0) > 0
              ? 'Review queue'
              : null,
          onPressed: totals != null && totals.unclassifiedCount > 0
              ? () => context.go(AppRoutes.unclassifiedQueue)
              : null,
        ),
        const SizedBox(height: AppSpacing.md),
        _TopCategoriesSection(
          isLoading: topCategoriesAsync.isLoading && topCategories.isEmpty,
          categories: topCategories,
          unclassifiedCount: totals?.unclassifiedCount ?? 0,
        ),
      ],
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.totals, required this.bridgeDescription});

  final DashboardTotals? totals;
  final String bridgeDescription;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final monthAmount = formatCurrencyMinor(
      totals?.monthTotalMinor,
      currencyCode: 'ETB',
    );

    return AppCard(
      color: colorScheme.primaryContainer.withValues(alpha: 0.88),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'This month',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      totals == null ? 'Loading...' : monthAmount,
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: colorScheme.onPrimaryContainer,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Reviewed expenses only. Drafts and ignored items stay out of spending totals.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onPrimaryContainer.withValues(
                          alpha: 0.78,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              CircleAvatar(
                radius: 26,
                backgroundColor: colorScheme.surface.withValues(alpha: 0.72),
                child: Icon(
                  Icons.insights_rounded,
                  color: colorScheme.primary,
                  size: 28,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            bridgeDescription,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: colorScheme.onPrimaryContainer.withValues(alpha: 0.78),
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricGrid extends StatelessWidget {
  const _MetricGrid({required this.totals});

  final DashboardTotals? totals;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.md,
      runSpacing: AppSpacing.md,
      children: [
        _MetricCard(
          label: 'Today',
          value: totals == null
              ? '...'
              : formatCurrencyMinor(
                  totals!.todayTotalMinor,
                  currencyCode: 'ETB',
                ),
          hint: 'Saved today',
        ),
        _MetricCard(
          label: 'This week',
          value: totals == null
              ? '...'
              : formatCurrencyMinor(
                  totals!.weekTotalMinor,
                  currencyCode: 'ETB',
                ),
          hint: 'Last 7 days',
        ),
        _MetricCard(
          label: 'Unclassified',
          value: totals == null ? '...' : '${totals!.unclassifiedCount}',
          hint: 'Waiting in queue',
          emphasize: totals != null && totals!.unclassifiedCount > 0,
        ),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.value,
    required this.hint,
    this.emphasize = false,
  });

  final String label;
  final String value;
  final String hint;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      width: 160,
      child: AppCard(
        color: emphasize
            ? colorScheme.secondaryContainer.withValues(alpha: 0.9)
            : colorScheme.surface,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: AppSpacing.md),
            Text(
              value,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontSize: 24),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(hint, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}

class _RecentSpendingSection extends StatelessWidget {
  const _RecentSpendingSection({required this.isLoading, required this.items});

  final bool isLoading;
  final List<RecentSpendingItem> items;

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const AppCard(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
          child: Center(child: CircularProgressIndicator()),
        ),
      );
    }

    if (items.isEmpty) {
      return AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'No reviewed spending yet',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Classify a draft from the queue and your recent spending will start showing up here.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      );
    }

    return AppCard(
      child: Column(
        children: [
          for (var index = 0; index < items.length; index++) ...[
            _RecentTransactionRow(item: items[index]),
            if (index != items.length - 1)
              const SizedBox(height: AppSpacing.md),
          ],
        ],
      ),
    );
  }
}

class _RecentTransactionRow extends StatelessWidget {
  const _RecentTransactionRow({required this.item});

  final RecentSpendingItem item;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () =>
          context.push(AppRoutes.transactionDetailPath(item.transactionId)),
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: Theme.of(
                context,
              ).colorScheme.surfaceContainerHighest,
              child: Text(
                _initialFor(item.merchantName),
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.merchantName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: [
                      StatusBadge(label: item.categoryName),
                      StatusBadge(label: item.sourceLabel),
                      if (item.hasUserEdits)
                        const StatusBadge(
                          label: 'Edited',
                          icon: Icons.edit_rounded,
                        ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  formatCurrencyMinor(
                    item.amountMinor,
                    currencyCode: item.currencyCode,
                  ),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  formatDateTime(item.occurredAt),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TopCategoriesSection extends StatelessWidget {
  const _TopCategoriesSection({
    required this.isLoading,
    required this.categories,
    required this.unclassifiedCount,
  });

  final bool isLoading;
  final List<TopCategorySummary> categories;
  final int unclassifiedCount;

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const AppCard(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
          child: Center(child: CircularProgressIndicator()),
        ),
      );
    }

    if (categories.isEmpty) {
      return AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'No category trends yet',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              unclassifiedCount > 0
                  ? 'You already have drafts waiting. Classify them to unlock category summaries.'
                  : 'Once you classify a few expenses, your top categories will show up here.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      );
    }

    final highestTotal = categories.first.totalMinor <= 0
        ? 1
        : categories.first.totalMinor;

    return AppCard(
      child: Column(
        children: [
          for (var index = 0; index < categories.length; index++) ...[
            _TopCategoryRow(
              item: categories[index],
              highestTotal: highestTotal,
            ),
            if (index != categories.length - 1)
              const SizedBox(height: AppSpacing.lg),
          ],
        ],
      ),
    );
  }
}

class _TopCategoryRow extends StatelessWidget {
  const _TopCategoryRow({required this.item, required this.highestTotal});

  final TopCategorySummary item;
  final int highestTotal;

  @override
  Widget build(BuildContext context) {
    final color = colorFromCategoryValue(item.colorValue);
    final progress = highestTotal == 0 ? 0.0 : item.totalMinor / highestTotal;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: color.withValues(alpha: 0.14),
              child: Icon(
                iconForCategoryName(item.iconName),
                color: color,
                size: 18,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.categoryName,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${item.transactionCount} saved transactions',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            Text(
              formatCurrencyMinor(item.totalMinor, currencyCode: 'ETB'),
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: progress.clamp(0.0, 1.0),
            minHeight: 10,
            backgroundColor: color.withValues(alpha: 0.14),
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, this.actionLabel, this.onPressed});

  final String title;
  final String? actionLabel;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(title, style: Theme.of(context).textTheme.titleLarge),
        ),
        if (actionLabel != null && onPressed != null)
          TextButton(onPressed: onPressed, child: Text(actionLabel!)),
      ],
    );
  }
}

String _initialFor(String merchantName) {
  if (merchantName.trim().isEmpty) {
    return '?';
  }

  return merchantName.trim()[0].toUpperCase();
}
