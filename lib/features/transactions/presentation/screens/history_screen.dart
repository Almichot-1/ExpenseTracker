import 'package:expense_tracker/app/providers.dart';
import 'package:expense_tracker/app/theme/app_spacing.dart';
import 'package:expense_tracker/core/navigation/app_routes.dart';
import 'package:expense_tracker/core/utils/formatters.dart';
import 'package:expense_tracker/features/transactions/domain/transaction_lifecycle.dart';
import 'package:expense_tracker/shared/widgets/app_card.dart';
import 'package:expense_tracker/shared/widgets/app_screen.dart';
import 'package:expense_tracker/shared/widgets/status_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactions = ref.watch(reviewedTransactionsProvider);
    final items = transactions.valueOrNull ?? const [];

    return AppScreen(
      title: 'History',
      subtitle:
          'Classified and ignored transactions stay here after they leave the draft queue.',
      children: [
        if (transactions.isLoading)
          const AppCard(child: Center(child: CircularProgressIndicator()))
        else if (items.isEmpty) ...[
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Nothing reviewed yet',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'Once you classify or ignore a saved draft, it will show up here for later reference.',
                  style: Theme.of(context).textTheme.bodyLarge,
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
                              transaction.rawTitle ??
                              'Saved transaction',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 4),
                        StatusBadge(
                          label: _historyStatusLabel(
                            TransactionClassificationStatus.fromStorage(
                              transaction.classificationStatus,
                            ),
                          ),
                          icon: _historyStatusIcon(
                            TransactionClassificationStatus.fromStorage(
                              transaction.classificationStatus,
                            ),
                          ),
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

String _historyStatusLabel(TransactionClassificationStatus status) {
  switch (status) {
    case TransactionClassificationStatus.classified:
      return 'Classified';
    case TransactionClassificationStatus.ignored:
      return 'Ignored';
    case TransactionClassificationStatus.draft:
      return 'Draft';
    case TransactionClassificationStatus.unclassified:
      return 'Unclassified';
  }
}

IconData _historyStatusIcon(TransactionClassificationStatus status) {
  switch (status) {
    case TransactionClassificationStatus.classified:
      return Icons.task_alt_rounded;
    case TransactionClassificationStatus.ignored:
      return Icons.visibility_off_rounded;
    case TransactionClassificationStatus.draft:
      return Icons.edit_note_rounded;
    case TransactionClassificationStatus.unclassified:
      return Icons.pending_actions_rounded;
  }
}

String _avatarInitial(String? merchantName) {
  if (merchantName == null || merchantName.trim().isEmpty) {
    return '?';
  }

  return merchantName.trim()[0].toUpperCase();
}
