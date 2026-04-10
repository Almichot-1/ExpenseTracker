import 'dart:typed_data';

import 'package:expense_tracker/app/theme/app_spacing.dart';
import 'package:expense_tracker/features/notification_bridge/domain/notification_filter_decision.dart';
import 'package:expense_tracker/features/source_apps/application/source_app_catalog_controller.dart';
import 'package:expense_tracker/features/source_apps/application/source_app_catalog_state.dart';
import 'package:expense_tracker/features/source_apps/domain/source_app_catalog_item.dart';
import 'package:expense_tracker/shared/widgets/app_card.dart';
import 'package:expense_tracker/shared/widgets/status_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SourceAppSelectionPanel extends ConsumerStatefulWidget {
  const SourceAppSelectionPanel({
    super.key,
    this.showRecentFilteringDecisions = false,
  });

  final bool showRecentFilteringDecisions;

  @override
  ConsumerState<SourceAppSelectionPanel> createState() =>
      _SourceAppSelectionPanelState();
}

class _SourceAppSelectionPanelState
    extends ConsumerState<SourceAppSelectionPanel> {
  late final TextEditingController _searchController;
  late final AppLifecycleListener _appLifecycleListener;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _appLifecycleListener = AppLifecycleListener(
      onResume: () {
        ref
            .read(sourceAppCatalogControllerProvider.notifier)
            .refreshPermissionStatus();
      },
    );
  }

  @override
  void dispose() {
    _appLifecycleListener.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(sourceAppCatalogControllerProvider);
    final controller = ref.read(sourceAppCatalogControllerProvider.notifier);
    final query = _searchController.text.trim().toLowerCase();
    final filteredItems = state.items
        .where((item) {
          if (query.isEmpty) {
            return true;
          }

          final label = item.displayName.toLowerCase();
          final packageName = item.packageName.toLowerCase();
          return label.contains(query) || packageName.contains(query);
        })
        .toList(growable: false);

    final recommendedItems = filteredItems
        .where((item) => item.isInstalled && item.isLikelyFinanceApp)
        .toList(growable: false);
    final installedOtherItems = filteredItems
        .where((item) => item.isInstalled && !item.isLikelyFinanceApp)
        .toList(growable: false);
    final unavailableItems = filteredItems
        .where((item) => !item.isInstalled)
        .toList(growable: false);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SelectionHeader(
          state: state,
          onOpenSettings: controller.openNotificationListenerSettings,
          onRefresh: controller.refreshCatalog,
        ),
        if (state.errorMessage != null) ...[
          const SizedBox(height: AppSpacing.md),
          _InlineMessageCard(message: state.errorMessage!),
        ],
        const SizedBox(height: AppSpacing.lg),
        if (state.items.length > 6 || query.isNotEmpty)
          TextField(
            controller: _searchController,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search_rounded),
              hintText: 'Search installed apps',
            ),
          ),
        if (state.items.length > 6 || query.isNotEmpty)
          const SizedBox(height: AppSpacing.lg),
        if (state.isLoading)
          const _LoadingCatalogCard()
        else ...[
          if (!state.hasLikelyFinanceApps && query.isEmpty) ...[
            const _NoLikelyFinanceAppsCard(),
            const SizedBox(height: AppSpacing.lg),
          ],
          if (recommendedItems.isNotEmpty) ...[
            _SectionHeading(
              title: 'Recommended finance apps',
              subtitle: 'These look most likely to send transaction alerts.',
            ),
            const SizedBox(height: AppSpacing.md),
            for (final item in recommendedItems) ...[
              _SourceAppTile(
                item: item,
                onToggle: () => controller.toggleSourceApp(item),
              ),
              const SizedBox(height: AppSpacing.md),
            ],
          ],
          if (installedOtherItems.isNotEmpty) ...[
            if (recommendedItems.isNotEmpty)
              const SizedBox(height: AppSpacing.lg),
            _SectionHeading(
              title: 'Other installed apps',
              subtitle:
                  'You can still monitor these manually if a finance app was not detected automatically.',
            ),
            const SizedBox(height: AppSpacing.md),
            for (final item in installedOtherItems) ...[
              _SourceAppTile(
                item: item,
                onToggle: () => controller.toggleSourceApp(item),
              ),
              const SizedBox(height: AppSpacing.md),
            ],
          ],
          if (unavailableItems.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.lg),
            _SectionHeading(
              title: 'Previously selected',
              subtitle:
                  'These sources were saved locally before but are not installed right now.',
            ),
            const SizedBox(height: AppSpacing.md),
            for (final item in unavailableItems) ...[
              _SourceAppTile(
                item: item,
                onToggle: () => controller.toggleSourceApp(item),
              ),
              const SizedBox(height: AppSpacing.md),
            ],
          ],
          if (filteredItems.isEmpty)
            _EmptySearchCard(query: _searchController.text.trim()),
        ],
        if (widget.showRecentFilteringDecisions) ...[
          const SizedBox(height: AppSpacing.xl),
          _FilteringDecisionSection(decisions: state.recentDecisions),
        ],
      ],
    );
  }
}

class _SelectionHeader extends StatelessWidget {
  const _SelectionHeader({
    required this.state,
    required this.onOpenSettings,
    required this.onRefresh,
  });

  final SourceAppCatalogState state;
  final Future<void> Function() onOpenSettings;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return AppCard(
      color: colorScheme.surface.withValues(alpha: 0.94),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              StatusBadge(
                label: '${state.selectedCount} selected',
                icon: Icons.check_circle_outline_rounded,
              ),
              StatusBadge(
                label: state.isNotificationAccessGranted
                    ? 'Access enabled'
                    : 'Access needed',
                icon: state.isNotificationAccessGranted
                    ? Icons.notifications_active_rounded
                    : Icons.notifications_off_rounded,
                backgroundColor: state.isNotificationAccessGranted
                    ? colorScheme.primaryContainer
                    : const Color(0xFFFFE8D6),
                foregroundColor: state.isNotificationAccessGranted
                    ? colorScheme.primary
                    : const Color(0xFF9A4D11),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'Only selected apps are monitored',
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Choose the finance apps you trust. Notification text stays on this device, and anything outside your selected package whitelist is ignored.',
            style: theme.textTheme.bodyLarge,
          ),
          const SizedBox(height: AppSpacing.lg),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              FilledButton.icon(
                onPressed: () => onRefresh(),
                icon: state.isRefreshing
                    ? const SizedBox.square(
                        dimension: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.refresh_rounded),
                label: Text(
                  state.isRefreshing ? 'Refreshing…' : 'Refresh app list',
                ),
              ),
              OutlinedButton.icon(
                onPressed: () => onOpenSettings(),
                icon: const Icon(Icons.settings_rounded),
                label: const Text('Notification access'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: theme.textTheme.titleLarge),
        const SizedBox(height: AppSpacing.xs),
        Text(subtitle, style: theme.textTheme.bodyMedium),
      ],
    );
  }
}

class _SourceAppTile extends StatelessWidget {
  const _SourceAppTile({required this.item, required this.onToggle});

  final SourceAppCatalogItem item;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AppCard(
      onTap: item.canEnable || item.isEnabled ? onToggle : null,
      color: item.isEnabled
          ? colorScheme.primaryContainer.withValues(alpha: 0.7)
          : colorScheme.surface.withValues(alpha: 0.92),
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _AppIcon(
            iconBytes: item.iconBytes,
            fallbackLabel: item.displayName,
            isHighlighted: item.isEnabled,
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
                        item.displayName,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    Switch(
                      value: item.isEnabled,
                      onChanged: item.canEnable || item.isEnabled
                          ? (_) => onToggle()
                          : null,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  item.packageName,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    if (item.isLikelyFinanceApp)
                      const _MiniPill(
                        label: 'Finance-like',
                        icon: Icons.account_balance_wallet_rounded,
                      ),
                    if (!item.isInstalled)
                      const _MiniPill(
                        label: 'Not installed',
                        icon: Icons.inventory_2_outlined,
                      ),
                    if (item.isSystemApp)
                      const _MiniPill(
                        label: 'System app',
                        icon: Icons.shield_outlined,
                      ),
                    if (item.lastSeenAt != null)
                      _MiniPill(
                        label: _formatLastSeen(item.lastSeenAt!),
                        icon: Icons.access_time_rounded,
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

  static String _formatLastSeen(DateTime dateTime) {
    final local = dateTime.toLocal();
    final month = local.month.toString().padLeft(2, '0');
    final day = local.day.toString().padLeft(2, '0');
    final hour = local.hour.toString().padLeft(2, '0');
    final minute = local.minute.toString().padLeft(2, '0');
    return 'Seen $month/$day $hour:$minute';
  }
}

class _AppIcon extends StatelessWidget {
  const _AppIcon({
    required this.iconBytes,
    required this.fallbackLabel,
    required this.isHighlighted,
  });

  final Uint8List? iconBytes;
  final String fallbackLabel;
  final bool isHighlighted;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final backgroundColor = isHighlighted
        ? colorScheme.primary.withValues(alpha: 0.12)
        : colorScheme.surfaceContainerHighest.withValues(alpha: 0.72);

    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      alignment: Alignment.center,
      child: iconBytes != null && iconBytes!.isNotEmpty
          ? Image.memory(iconBytes!, fit: BoxFit.cover)
          : Text(
              fallbackLabel.trim().isEmpty
                  ? '?'
                  : fallbackLabel.trim().substring(0, 1).toUpperCase(),
              style: Theme.of(context).textTheme.titleLarge,
            ),
    );
  }
}

class _MiniPill extends StatelessWidget {
  const _MiniPill({required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.68),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: colorScheme.primary),
          const SizedBox(width: 6),
          Text(label, style: Theme.of(context).textTheme.labelMedium),
        ],
      ),
    );
  }
}

class _LoadingCatalogCard extends StatelessWidget {
  const _LoadingCatalogCard();

  @override
  Widget build(BuildContext context) {
    return const AppCard(
      child: Row(
        children: [
          SizedBox.square(
            dimension: 24,
            child: CircularProgressIndicator(strokeWidth: 2.4),
          ),
          SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text('Loading installed apps and local source selections…'),
          ),
        ],
      ),
    );
  }
}

class _NoLikelyFinanceAppsCard extends StatelessWidget {
  const _NoLikelyFinanceAppsCard();

  @override
  Widget build(BuildContext context) {
    return const _InlineMessageCard(
      message:
          'No likely finance apps were detected automatically. You can still search your installed apps and enable the right package manually.',
    );
  }
}

class _EmptySearchCard extends StatelessWidget {
  const _EmptySearchCard({required this.query});

  final String query;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Text(
        query.isEmpty
            ? 'No installed apps are available to monitor on this device.'
            : 'No apps matched "$query". Try searching by app name or package.',
      ),
    );
  }
}

class _InlineMessageCard extends StatelessWidget {
  const _InlineMessageCard({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      color: const Color(0xFFFFF4E6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline_rounded, color: Color(0xFF9A4D11)),
          const SizedBox(width: AppSpacing.md),
          Expanded(child: Text(message)),
        ],
      ),
    );
  }
}

class _FilteringDecisionSection extends StatelessWidget {
  const _FilteringDecisionSection({required this.decisions});

  final List<NotificationFilterDecision> decisions;

  @override
  Widget build(BuildContext context) {
    if (decisions.isEmpty) {
      return AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Recent source filtering',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Once notifications start arriving, the app will show whether each source package was allowed or ignored.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      );
    }

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Recent source filtering',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: AppSpacing.lg),
          for (var index = 0; index < decisions.length; index++) ...[
            _FilteringDecisionRow(decision: decisions[index]),
            if (index < decisions.length - 1) ...[
              const SizedBox(height: AppSpacing.md),
              const Divider(),
              const SizedBox(height: AppSpacing.md),
            ],
          ],
        ],
      ),
    );
  }
}

class _FilteringDecisionRow extends StatelessWidget {
  const _FilteringDecisionRow({required this.decision});

  final NotificationFilterDecision decision;

  @override
  Widget build(BuildContext context) {
    final accepted = decision.outcome == NotificationFilterOutcome.accepted;
    final badgeColor = accepted
        ? Theme.of(context).colorScheme.primaryContainer
        : const Color(0xFFFFE8D6);
    final foregroundColor = accepted
        ? Theme.of(context).colorScheme.primary
        : const Color(0xFF9A4D11);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StatusBadge(
          label: decision.statusLabel,
          icon: accepted ? Icons.check_rounded : Icons.block_rounded,
          backgroundColor: badgeColor,
          foregroundColor: foregroundColor,
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                decision.appLabel,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                decision.packageName,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                decision.reasonLabel,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
