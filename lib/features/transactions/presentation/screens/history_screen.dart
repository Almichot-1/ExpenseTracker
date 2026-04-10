import 'package:expense_tracker/app/providers.dart';
import 'package:expense_tracker/app/theme/app_color_tokens.dart';
import 'package:expense_tracker/app/theme/app_spacing.dart';
import 'package:expense_tracker/core/database/app_database.dart';
import 'package:expense_tracker/core/navigation/app_routes.dart';
import 'package:expense_tracker/core/utils/formatters.dart';
import 'package:expense_tracker/features/categories/presentation/category_visuals.dart';
import 'package:expense_tracker/features/transactions/application/transaction_history_controller.dart';
import 'package:expense_tracker/features/transactions/domain/transaction_history_filter.dart';
import 'package:expense_tracker/features/transactions/domain/transaction_history_item.dart';
import 'package:expense_tracker/features/transactions/domain/transaction_lifecycle.dart';
import 'package:expense_tracker/shared/widgets/app_card.dart';
import 'package:expense_tracker/shared/widgets/status_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class HistoryScreen extends ConsumerStatefulWidget {
  const HistoryScreen({super.key});

  @override
  ConsumerState<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends ConsumerState<HistoryScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    final initialState = ref.read(transactionHistoryControllerProvider);
    _searchController = TextEditingController(text: initialState.searchDraft);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filterState = ref.watch(transactionHistoryControllerProvider);
    final historyAsync = ref.watch(filteredHistoryTransactionsProvider);
    final categories =
        ref.watch(activeCategoriesProvider).valueOrNull ?? const [];
    final sourceApps = ref.watch(sourceAppsProvider).valueOrNull ?? const [];
    final totals = ref.watch(dashboardTotalsProvider).valueOrNull;
    final items = historyAsync.valueOrNull ?? const <TransactionHistoryItem>[];

    if (_searchController.text != filterState.searchDraft) {
      _searchController.value = _searchController.value.copyWith(
        text: filterState.searchDraft,
        selection: TextSelection.collapsed(
          offset: filterState.searchDraft.length,
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColorTokens.background, AppColorTokens.backgroundAlt],
          ),
        ),
        child: Stack(
          children: [
            const _HistoryBackdrop(),
            SafeArea(
              child: CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.pageHorizontal,
                      AppSpacing.xl,
                      AppSpacing.pageHorizontal,
                      AppSpacing.md,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: _HistoryHeader(
                        queueCount: totals?.unclassifiedCount ?? 0,
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.pageHorizontal,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: _HistorySearchCard(
                        controller: _searchController,
                        onChanged: ref
                            .read(transactionHistoryControllerProvider.notifier)
                            .setSearchDraft,
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.pageHorizontal,
                      AppSpacing.lg,
                      AppSpacing.pageHorizontal,
                      0,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: _HistoryFiltersBar(
                        filterState: filterState,
                        categories: categories,
                        sourceApps: sourceApps,
                        onDateChanged: ref
                            .read(transactionHistoryControllerProvider.notifier)
                            .setDateFilter,
                        onCategoryChanged: ref
                            .read(transactionHistoryControllerProvider.notifier)
                            .setCategory,
                        onSourceChanged: ref
                            .read(transactionHistoryControllerProvider.notifier)
                            .setSourcePackage,
                        onClear: ref
                            .read(transactionHistoryControllerProvider.notifier)
                            .clearFilters,
                      ),
                    ),
                  ),
                  if (historyAsync.isLoading && items.isEmpty)
                    const SliverFillRemaining(
                      hasScrollBody: false,
                      child: Padding(
                        padding: EdgeInsets.all(AppSpacing.pageHorizontal),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    )
                  else if (historyAsync.hasError)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Padding(
                        padding: const EdgeInsets.all(
                          AppSpacing.pageHorizontal,
                        ),
                        child: AppCard(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'History could not be loaded',
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              const SizedBox(height: AppSpacing.md),
                              Text(
                                historyAsync.error.toString(),
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  else if (items.isEmpty)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Padding(
                        padding: const EdgeInsets.all(
                          AppSpacing.pageHorizontal,
                        ),
                        child: _HistoryEmptyState(
                          hasActiveFilters: filterState.hasActiveFilters,
                          queueCount: totals?.unclassifiedCount ?? 0,
                          onClearFilters: ref
                              .read(
                                transactionHistoryControllerProvider.notifier,
                              )
                              .clearFilters,
                        ),
                      ),
                    )
                  else
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.pageHorizontal,
                        AppSpacing.lg,
                        AppSpacing.pageHorizontal,
                        120,
                      ),
                      sliver: SliverList.builder(
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          final item = items[index];
                          return Padding(
                            padding: const EdgeInsets.only(
                              bottom: AppSpacing.md,
                            ),
                            child: _HistoryListItem(item: item),
                          );
                        },
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HistoryHeader extends StatelessWidget {
  const _HistoryHeader({required this.queueCount});

  final int queueCount;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'History',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Search, filter, and revisit the expenses you already reviewed.',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        StatusBadge(
          label: queueCount > 0 ? '$queueCount drafts' : 'Reviewed',
          icon: queueCount > 0 ? Icons.inbox_rounded : Icons.history_rounded,
        ),
      ],
    );
  }
}

class _HistorySearchCard extends StatelessWidget {
  const _HistorySearchCard({required this.controller, required this.onChanged});

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          prefixIcon: const Icon(Icons.search_rounded),
          hintText: 'Search merchant or note',
          suffixIcon: controller.text.isEmpty
              ? null
              : IconButton(
                  onPressed: () {
                    controller.clear();
                    onChanged('');
                  },
                  icon: const Icon(Icons.close_rounded),
                ),
        ),
      ),
    );
  }
}

class _HistoryFiltersBar extends StatelessWidget {
  const _HistoryFiltersBar({
    required this.filterState,
    required this.categories,
    required this.sourceApps,
    required this.onDateChanged,
    required this.onCategoryChanged,
    required this.onSourceChanged,
    required this.onClear,
  });

  final TransactionHistoryFilter filterState;
  final List<Category> categories;
  final List<SourceApp> sourceApps;
  final ValueChanged<TransactionHistoryDateFilter> onDateChanged;
  final ValueChanged<int?> onCategoryChanged;
  final ValueChanged<String?> onSourceChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final selectedCategory = _findCategoryById(
      categories,
      filterState.categoryId,
    );
    final selectedSource = _findSourceAppByPackage(
      sourceApps,
      filterState.sourcePackageName,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final filter in TransactionHistoryDateFilter.values) ...[
                ChoiceChip(
                  label: Text(filter.label),
                  selected: filterState.dateFilter == filter,
                  onSelected: (_) => onDateChanged(filter),
                ),
                const SizedBox(width: AppSpacing.sm),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            PopupMenuButton<int?>(
              initialValue: filterState.categoryId,
              onSelected: onCategoryChanged,
              itemBuilder: (context) {
                return [
                  const PopupMenuItem<int?>(
                    value: null,
                    child: Text('All categories'),
                  ),
                  for (final category in categories)
                    PopupMenuItem<int?>(
                      value: category.id,
                      child: Text(category.name),
                    ),
                ];
              },
              child: _FilterPill(
                label: selectedCategory?.name ?? 'Category',
                icon: Icons.category_rounded,
                active: selectedCategory != null,
              ),
            ),
            PopupMenuButton<String?>(
              initialValue: filterState.sourcePackageName,
              onSelected: onSourceChanged,
              itemBuilder: (context) {
                return [
                  const PopupMenuItem<String?>(
                    value: null,
                    child: Text('All sources'),
                  ),
                  for (final source in sourceApps)
                    PopupMenuItem<String?>(
                      value: source.packageName,
                      child: Text(source.displayName),
                    ),
                ];
              },
              child: _FilterPill(
                label: selectedSource?.displayName ?? 'Source',
                icon: Icons.apps_rounded,
                active: selectedSource != null,
              ),
            ),
            if (filterState.hasActiveFilters)
              ActionChip(
                onPressed: onClear,
                avatar: const Icon(Icons.refresh_rounded, size: 18),
                label: const Text('Clear'),
              ),
          ],
        ),
      ],
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.icon,
    required this.active,
  });

  final String label;
  final IconData icon;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: active
            ? colorScheme.primaryContainer
            : colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 18,
            color: active ? colorScheme.primary : colorScheme.onSurfaceVariant,
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: active
                  ? colorScheme.primary
                  : colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(width: 4),
          Icon(
            Icons.expand_more_rounded,
            size: 18,
            color: active ? colorScheme.primary : colorScheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}

class _HistoryEmptyState extends StatelessWidget {
  const _HistoryEmptyState({
    required this.hasActiveFilters,
    required this.queueCount,
    required this.onClearFilters,
  });

  final bool hasActiveFilters;
  final int queueCount;
  final VoidCallback onClearFilters;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AppCard(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              hasActiveFilters
                  ? 'No matches for these filters'
                  : 'No reviewed transactions yet',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              hasActiveFilters
                  ? 'Try broadening the date, source, or category filters to see more results.'
                  : queueCount > 0
                  ? 'You already have draft expenses waiting. Classify them and they will show up here.'
                  : 'Once you review saved drafts, your spending history will appear here in chronological order.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: AppSpacing.lg),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: hasActiveFilters
                    ? onClearFilters
                    : () => context.go(AppRoutes.unclassifiedQueue),
                icon: Icon(
                  hasActiveFilters
                      ? Icons.refresh_rounded
                      : Icons.inbox_rounded,
                ),
                label: Text(
                  hasActiveFilters
                      ? 'Clear filters'
                      : 'Open unclassified queue',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HistoryListItem extends StatelessWidget {
  const _HistoryListItem({required this.item});

  final TransactionHistoryItem item;

  @override
  Widget build(BuildContext context) {
    final status = TransactionClassificationStatus.fromStorage(
      item.classificationStatus,
    );

    return AppCard(
      onTap: () => context.push(AppRoutes.transactionDetailPath(item.id)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: colorFromCategoryValue(
              item.categoryColorValue,
            ).withValues(alpha: 0.14),
            child: Icon(
              iconForCategoryName(item.categoryIconName),
              color: colorFromCategoryValue(item.categoryColorValue),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.merchantName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Text(
                      formatCurrencyMinor(
                        item.amountMinor,
                        currencyCode: item.currencyCode,
                      ),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  formatDateTime(item.occurredAt),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                if (item.note != null && item.note!.trim().isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    item.note!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    StatusBadge(label: item.categoryName),
                    StatusBadge(label: item.sourceLabel),
                    if (status == TransactionClassificationStatus.ignored)
                      const StatusBadge(
                        label: 'Ignored',
                        icon: Icons.visibility_off_rounded,
                      ),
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
        ],
      ),
    );
  }
}

class _HistoryBackdrop extends StatelessWidget {
  const _HistoryBackdrop();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return IgnorePointer(
      child: Stack(
        children: [
          Positioned(
            top: -90,
            right: -60,
            child: Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: colorScheme.primary.withValues(alpha: 0.08),
              ),
            ),
          ),
          Positioned(
            top: 220,
            left: -70,
            child: Container(
              width: 170,
              height: 170,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: colorScheme.tertiary.withValues(alpha: 0.08),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Category? _findCategoryById(List<Category> categories, int? categoryId) {
  if (categoryId == null) {
    return null;
  }

  for (final category in categories) {
    if (category.id == categoryId) {
      return category;
    }
  }

  return null;
}

SourceApp? _findSourceAppByPackage(
  List<SourceApp> sourceApps,
  String? packageName,
) {
  if (packageName == null || packageName.trim().isEmpty) {
    return null;
  }

  for (final sourceApp in sourceApps) {
    if (sourceApp.packageName == packageName) {
      return sourceApp;
    }
  }

  return null;
}
