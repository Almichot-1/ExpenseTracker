import 'package:expense_tracker/app/providers.dart';
import 'package:expense_tracker/app/theme/app_spacing.dart';
import 'package:expense_tracker/core/utils/formatters.dart';
import 'package:expense_tracker/shared/widgets/app_card.dart';
import 'package:expense_tracker/shared/widgets/app_screen.dart';
import 'package:expense_tracker/shared/widgets/status_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TransactionDetailScreen extends ConsumerWidget {
  const TransactionDetailScreen({super.key, required this.transactionId});

  final int transactionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactionAsync = ref.watch(transactionByIdProvider(transactionId));
    final categories =
        ref.watch(activeCategoriesProvider).valueOrNull ?? const [];

    return transactionAsync.when(
      data: (transaction) {
        if (transaction == null) {
          return AppScreen(
            title: 'Transaction detail',
            subtitle:
                'The requested draft could not be found in local storage.',
            showBackButton: true,
            headerTrailing: const StatusBadge(
              label: 'Placeholder',
              icon: Icons.design_services_rounded,
            ),
            children: [
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'No stored transaction yet',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      'Future phases will show normalized notification data, parse state, source app metadata, and category assignment here.',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
            ],
          );
        }

        String? categoryName;
        for (final category in categories) {
          if (category.id == transaction.categoryId) {
            categoryName = category.name;
            break;
          }
        }

        return AppScreen(
          title: 'Transaction detail',
          subtitle:
              'Saved draft state, reminder tracking, and raw notification fields.',
          showBackButton: true,
          headerTrailing: StatusBadge(
            label: transaction.classificationStatus,
            icon: Icons.label_rounded,
          ),
          children: [
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    formatCurrencyMinor(
                      transaction.amountMinor,
                      currencyCode: transaction.currencyCode,
                    ),
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: [
                      StatusBadge(label: 'Parse: ${transaction.parseStatus}'),
                      StatusBadge(
                        label: 'Reminder: ${transaction.reminderStatus}',
                      ),
                      StatusBadge(
                        label: transaction.hasUserEdits
                            ? 'User edited'
                            : 'Original draft',
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            AppCard(
              child: Column(
                children: [
                  _DetailRow(
                    label: 'Source app',
                    value:
                        transaction.sourceAppLabel ??
                        transaction.sourcePackageName ??
                        'Unavailable',
                  ),
                  _DetailRow(
                    label: 'Merchant',
                    value: transaction.merchantDisplayName ?? 'Not parsed yet',
                  ),
                  _DetailRow(
                    label: 'Occurred at',
                    value: formatDateTime(transaction.occurredAt),
                  ),
                  _DetailRow(
                    label: 'Captured at',
                    value: formatDateTime(transaction.capturedAt),
                  ),
                  _DetailRow(
                    label: 'Category',
                    value: categoryName ?? 'Not classified yet',
                  ),
                  _DetailRow(
                    label: 'Source package',
                    value: transaction.sourcePackageName ?? 'Unavailable',
                  ),
                  _DetailRow(
                    label: 'Notification tag',
                    value: transaction.sourceNotificationTag ?? 'Unavailable',
                    isLast: true,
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
                    'Notification payload',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  _PayloadBlock(
                    label: 'Raw title',
                    value: transaction.rawTitle ?? 'Empty',
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _PayloadBlock(
                    label: 'Raw body',
                    value: transaction.rawBody ?? 'Empty',
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _PayloadBlock(
                    label: 'Raw subtext',
                    value: transaction.rawSubText ?? 'Empty',
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _PayloadBlock(
                    label: 'Normalized text',
                    value:
                        transaction.normalizedText ?? 'Pending normalization',
                  ),
                ],
              ),
            ),
          ],
        );
      },
      loading: () => const AppScreen(
        title: 'Transaction detail',
        subtitle: 'Loading local transaction state.',
        showBackButton: true,
        children: [AppCard(child: Center(child: CircularProgressIndicator()))],
      ),
      error: (error, stackTrace) => AppScreen(
        title: 'Transaction detail',
        subtitle: 'The local draft could not be loaded.',
        showBackButton: true,
        children: [
          AppCard(
            child: Text(
              error.toString(),
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
    this.isLast = false,
  });

  final String label;
  final String value;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : AppSpacing.md),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
        ],
      ),
    );
  }
}

class _PayloadBlock extends StatelessWidget {
  const _PayloadBlock({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: 6),
          Text(value, style: Theme.of(context).textTheme.bodyLarge),
        ],
      ),
    );
  }
}
