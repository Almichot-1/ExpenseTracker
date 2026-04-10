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

class UnclassifiedQueueScreen extends ConsumerWidget {
  const UnclassifiedQueueScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactions = ref.watch(unclassifiedTransactionsProvider);
    final items = transactions.valueOrNull ?? const [];

    return AppScreen(
      title: 'Unclassified queue',
      subtitle:
          'Saved draft transactions stay here until you review them, even if you dismiss or miss a reminder notification.',
      headerTrailing: StatusBadge(
        label: '${items.length} waiting',
        icon: Icons.inbox_rounded,
      ),
      children: [
        if (transactions.isLoading)
          const AppCard(child: Center(child: CircularProgressIndicator()))
        else if (items.isEmpty) ...[
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Queue is clear',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'Draft expenses stay here until you classify or ignore them, so nothing gets lost if you miss a reminder.',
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
                    child: Icon(
                      Icons.receipt_long_rounded,
                      color: Theme.of(context).colorScheme.primary,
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
                              'Draft expense',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          transaction.rawBody ??
                              transaction.normalizedText ??
                              'Open to review the captured notification details.',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: AppSpacing.sm,
                          runSpacing: AppSpacing.sm,
                          children: [
                            StatusBadge(
                              label: _queueStatusLabel(
                                TransactionParseStatus.fromStorage(
                                  transaction.parseStatus,
                                ),
                              ),
                            ),
                            StatusBadge(
                              label:
                                  transaction.sourceAppLabel ??
                                  transaction.sourcePackageName ??
                                  'Captured source',
                            ),
                          ],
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

String _queueStatusLabel(TransactionParseStatus status) {
  switch (status) {
    case TransactionParseStatus.parsedExpense:
      return 'Ready to classify';
    case TransactionParseStatus.needsReview:
      return 'Needs review';
    case TransactionParseStatus.failedParse:
      return 'Check details';
    case TransactionParseStatus.ignored:
      return 'Ignored';
    case TransactionParseStatus.pending:
      return 'Draft';
  }
}
