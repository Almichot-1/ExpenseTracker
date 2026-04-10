import 'package:expense_tracker/app/providers.dart';
import 'package:expense_tracker/app/theme/app_spacing.dart';
import 'package:expense_tracker/core/navigation/app_routes.dart';
import 'package:expense_tracker/core/utils/formatters.dart';
import 'package:expense_tracker/shared/widgets/app_card.dart';
import 'package:expense_tracker/shared/widgets/app_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactions = ref.watch(allTransactionsProvider);
    final items = transactions.valueOrNull ?? const [];

    return AppScreen(
      title: 'History',
      subtitle:
          'Classified transactions will accumulate here. In Phase 1 the structure is ready, but no real transaction ingestion happens yet.',
      children: [
        if (transactions.isLoading)
          const AppCard(child: Center(child: CircularProgressIndicator()))
        else if (items.isEmpty) ...[
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'No transactions yet',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'Supported notification ingestion lands in a later phase. This screen is already wired to local storage and detail routing.',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: AppSpacing.lg),
                FilledButton.icon(
                  onPressed: () =>
                      context.push(AppRoutes.transactionDetailPath(0)),
                  icon: const Icon(Icons.open_in_new_rounded),
                  label: const Text('Preview detail layout'),
                ),
              ],
            ),
          ),
        ] else ...[
          for (final transaction in items) ...[
            AppCard(
              onTap: () =>
                  context.push(AppRoutes.transactionDetailPath(transaction.id)),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    child: Text(
                      _avatarInitial(transaction.merchantDisplayName),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          transaction.merchantDisplayName ??
                              'Draft transaction',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          formatDateTime(transaction.capturedAt),
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  Text(
                    formatCurrencyMinor(
                      transaction.amountMinor,
                      currencyCode: transaction.currencyCode,
                    ),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
          ],
        ],
      ],
    );
  }
}

String _avatarInitial(String? merchantName) {
  if (merchantName == null || merchantName.trim().isEmpty) {
    return '?';
  }

  return merchantName.trim()[0].toUpperCase();
}
