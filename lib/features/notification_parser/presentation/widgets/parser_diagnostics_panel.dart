import 'package:expense_tracker/app/providers.dart';
import 'package:expense_tracker/app/theme/app_spacing.dart';
import 'package:expense_tracker/features/notification_parser/domain/parsed_notification_result.dart';
import 'package:expense_tracker/shared/widgets/app_card.dart';
import 'package:expense_tracker/shared/widgets/status_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class ParserDiagnosticsPanel extends ConsumerWidget {
  const ParserDiagnosticsPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final parserResults = ref.watch(recentParsedNotificationsProvider);

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Parser diagnostics',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Recent monitored notifications parsed on-device. This helps validate rule behavior before draft persistence is added.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.lg),
          parserResults.when(
            data: (results) => _ResultsList(results: results),
            loading: () => const LinearProgressIndicator(minHeight: 2),
            error: (_, _) => Text(
              'Parser diagnostics are temporarily unavailable.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultsList extends StatelessWidget {
  const _ResultsList({required this.results});

  final List<ParsedNotificationResult> results;

  @override
  Widget build(BuildContext context) {
    if (results.isEmpty) {
      return Text(
        'No monitored notifications have reached the parser yet. Send a transaction alert from one of your selected apps to inspect the staged parser output.',
        style: Theme.of(context).textTheme.bodyMedium,
      );
    }

    final visibleResults = results.take(6).toList(growable: false);
    final expenseCount = visibleResults
        .where((result) => result.outcome == ParserOutcome.expenseCandidate)
        .length;
    final ignoredCount = visibleResults
        .where(
          (result) => result.outcome == ParserOutcome.ignoredNonTransaction,
        )
        .length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            StatusBadge(
              label: '${visibleResults.length} recent',
              icon: Icons.history_rounded,
            ),
            StatusBadge(
              label: '$expenseCount expense',
              icon: Icons.shopping_bag_rounded,
            ),
            StatusBadge(
              label: '$ignoredCount ignored',
              icon: Icons.visibility_off_rounded,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        for (final result in visibleResults) ...[
          _ParserResultTile(result: result),
          if (result != visibleResults.last)
            const SizedBox(height: AppSpacing.md),
        ],
      ],
    );
  }
}

class _ParserResultTile extends StatelessWidget {
  const _ParserResultTile({required this.result});

  final ParsedNotificationResult result;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final amountLabel = result.amountMinor != null
        ? '${result.currencyCode ?? 'ETB'} ${(result.amountMinor! / 100).toStringAsFixed(2)}'
        : 'No amount';
    final caption = [
      result.sourceAppLabel,
      DateFormat('MMM d, HH:mm').format(result.postedAt),
    ].join(' | ');

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              StatusBadge(
                label: result.outcome.label,
                icon: _outcomeIcon(result.outcome),
              ),
              StatusBadge(
                label: result.direction.label,
                icon: Icons.swap_horiz_rounded,
              ),
              StatusBadge(
                label: result.confidenceLabel,
                icon: Icons.speed_rounded,
              ),
              if (result.duplicateLikelihood != DuplicateLikelihood.none)
                StatusBadge(
                  label: result.duplicateLikelihood.label,
                  icon: Icons.copy_rounded,
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            result.merchantName ?? amountLabel,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          if (result.merchantName != null) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(amountLabel, style: Theme.of(context).textTheme.bodyLarge),
          ],
          const SizedBox(height: AppSpacing.sm),
          Text(
            caption,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            result.previewText,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            result.stageSummary,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  IconData _outcomeIcon(ParserOutcome outcome) {
    switch (outcome) {
      case ParserOutcome.expenseCandidate:
        return Icons.trending_down_rounded;
      case ParserOutcome.incomeCandidate:
        return Icons.trending_up_rounded;
      case ParserOutcome.uncertainTransaction:
        return Icons.rule_rounded;
      case ParserOutcome.failedParse:
        return Icons.error_outline_rounded;
      case ParserOutcome.ignoredNonTransaction:
        return Icons.do_not_disturb_on_rounded;
    }
  }
}
