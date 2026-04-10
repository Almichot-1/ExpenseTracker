import 'package:expense_tracker/app/providers.dart';
import 'package:expense_tracker/app/theme/app_spacing.dart';
import 'package:expense_tracker/core/database/app_database.dart';
import 'package:expense_tracker/core/navigation/app_routes.dart';
import 'package:expense_tracker/core/utils/formatters.dart';
import 'package:expense_tracker/features/transactions/application/transaction_detail_controller.dart';
import 'package:expense_tracker/features/transactions/domain/transaction_classification_input.dart';
import 'package:expense_tracker/features/transactions/domain/transaction_lifecycle.dart';
import 'package:expense_tracker/features/transactions/presentation/widgets/transaction_category_picker.dart';
import 'package:expense_tracker/shared/widgets/app_card.dart';
import 'package:expense_tracker/shared/widgets/app_screen.dart';
import 'package:expense_tracker/shared/widgets/status_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class TransactionDetailScreen extends ConsumerWidget {
  const TransactionDetailScreen({super.key, required this.transactionId});

  final int transactionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactionAsync = ref.watch(transactionByIdProvider(transactionId));
    final categoriesAsync = ref.watch(activeCategoriesProvider);

    return transactionAsync.when(
      data: (transaction) {
        if (transaction == null) {
          return _MissingTransactionState(transactionId: transactionId);
        }

        return _TransactionDetailLoaded(
          transaction: transaction,
          categories: categoriesAsync.valueOrNull ?? const <Category>[],
          areCategoriesLoading: categoriesAsync.isLoading,
          categoriesError: categoriesAsync.hasError
              ? 'Categories could not be loaded right now.'
              : null,
        );
      },
      loading: () => const _TransactionLoadingState(),
      error: (error, stackTrace) => _TransactionErrorState(
        transactionId: transactionId,
        message: error.toString(),
      ),
    );
  }
}

class _TransactionDetailLoaded extends ConsumerStatefulWidget {
  const _TransactionDetailLoaded({
    required this.transaction,
    required this.categories,
    required this.areCategoriesLoading,
    required this.categoriesError,
  });

  final Transaction transaction;
  final List<Category> categories;
  final bool areCategoriesLoading;
  final String? categoriesError;

  @override
  ConsumerState<_TransactionDetailLoaded> createState() =>
      _TransactionDetailLoadedState();
}

class _TransactionDetailLoadedState
    extends ConsumerState<_TransactionDetailLoaded> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _amountController;
  late final TextEditingController _merchantController;
  late final TextEditingController _noteController;

  int? _selectedCategoryId;
  DateTime? _seededUpdatedAt;
  bool _showCategoryValidation = false;

  @override
  void initState() {
    super.initState();
    _amountController = TextEditingController();
    _merchantController = TextEditingController();
    _noteController = TextEditingController();
    _seedFromTransaction(widget.transaction);
  }

  @override
  void didUpdateWidget(covariant _TransactionDetailLoaded oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_seededUpdatedAt != widget.transaction.updatedAt) {
      _seedFromTransaction(widget.transaction);
    }
  }

  @override
  void dispose() {
    _amountController.dispose();
    _merchantController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _seedFromTransaction(Transaction transaction) {
    _amountController.text = formatAmountInput(transaction.amountMinor);
    _merchantController.text = transaction.merchantDisplayName ?? '';
    _noteController.text = transaction.userNote ?? '';
    _selectedCategoryId = transaction.categoryId;
    _seededUpdatedAt = transaction.updatedAt;
    _showCategoryValidation = false;
  }

  @override
  Widget build(BuildContext context) {
    final actionState = ref.watch(
      transactionDetailControllerProvider(widget.transaction.id),
    );
    final classificationStatus = TransactionClassificationStatus.fromStorage(
      widget.transaction.classificationStatus,
    );
    final isCategoriesReady =
        !widget.areCategoriesLoading &&
        widget.categoriesError == null &&
        widget.categories.isNotEmpty;

    return AppScreen(
      title: _titleForStatus(classificationStatus),
      subtitle: _subtitleForStatus(classificationStatus),
      showBackButton: true,
      headerTrailing: _OutcomeBadge(status: classificationStatus),
      bottomBar: _TransactionActionBar(
        saveLabel: _saveLabelForStatus(classificationStatus),
        canIgnore:
            classificationStatus != TransactionClassificationStatus.ignored,
        isBusy: actionState.isBusy,
        isSaving: actionState.isSaving,
        isIgnoring: actionState.isIgnoring,
        onIgnore:
            classificationStatus == TransactionClassificationStatus.ignored
            ? null
            : _handleIgnore,
        onSave: isCategoriesReady ? _handleSave : null,
      ),
      children: [
        if (actionState.errorMessage != null) ...[
          _InlineMessageCard(
            icon: Icons.error_outline_rounded,
            title: 'We could not update this draft',
            message: actionState.errorMessage!,
            tone: _MessageTone.error,
          ),
          const SizedBox(height: AppSpacing.lg),
        ],
        if (widget.categoriesError != null) ...[
          _InlineMessageCard(
            icon: Icons.category_outlined,
            title: 'Categories are temporarily unavailable',
            message:
                'Try again in a moment. You will need categories before saving this expense.',
            tone: _MessageTone.warning,
          ),
          const SizedBox(height: AppSpacing.lg),
        ],
        Form(
          key: _formKey,
          child: Column(
            children: [
              _SummaryEditorCard(
                transaction: widget.transaction,
                amountController: _amountController,
                merchantController: _merchantController,
                isBusy: actionState.isBusy,
              ),
              const SizedBox(height: AppSpacing.lg),
              _CategorySection(
                categories: widget.categories,
                isLoading: widget.areCategoriesLoading,
                isEnabled: !actionState.isBusy,
                selectedCategoryId: _selectedCategoryId,
                showValidation: _showCategoryValidation,
                onSelected: (categoryId) {
                  setState(() {
                    _selectedCategoryId = categoryId;
                    _showCategoryValidation = false;
                  });
                },
              ),
              const SizedBox(height: AppSpacing.lg),
              _NoteCard(
                controller: _noteController,
                isBusy: actionState.isBusy,
              ),
              const SizedBox(height: AppSpacing.lg),
              _CapturedContextCard(transaction: widget.transaction),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _handleSave() async {
    ref
        .read(
          transactionDetailControllerProvider(widget.transaction.id).notifier,
        )
        .clearError();

    final formState = _formKey.currentState;
    final amountMinor = parseAmountInputToMinor(_amountController.text);
    final hasValidForm = formState?.validate() ?? false;

    if (_selectedCategoryId == null) {
      setState(() {
        _showCategoryValidation = true;
      });
    }

    if (!hasValidForm || _selectedCategoryId == null || amountMinor == null) {
      return;
    }

    final updated = await ref
        .read(
          transactionDetailControllerProvider(widget.transaction.id).notifier,
        )
        .saveClassification(
          TransactionClassificationInput(
            categoryId: _selectedCategoryId!,
            amountMinor: amountMinor,
            merchantName: _merchantController.text,
            userNote: _noteController.text,
          ),
        );

    if (!mounted || updated == null) {
      return;
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Expense saved to your history.')),
      );

    if (context.canPop()) {
      context.pop();
      return;
    }

    context.go(AppRoutes.history);
  }

  Future<void> _handleIgnore() async {
    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.pageHorizontal,
              0,
              AppSpacing.pageHorizontal,
              AppSpacing.xl,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ignore this draft?',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'It will leave the unclassified queue but stay available in history for later review.',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: AppSpacing.lg),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(false),
                        child: const Text('Keep draft'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: FilledButton(
                        onPressed: () => Navigator.of(context).pop(true),
                        child: const Text('Ignore'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );

    if (confirmed != true || !mounted) {
      return;
    }

    ref
        .read(
          transactionDetailControllerProvider(widget.transaction.id).notifier,
        )
        .clearError();

    final updated = await ref
        .read(
          transactionDetailControllerProvider(widget.transaction.id).notifier,
        )
        .ignoreTransaction(userNote: _noteController.text);

    if (!mounted || updated == null) {
      return;
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Draft ignored and moved out of the queue.'),
        ),
      );

    if (context.canPop()) {
      context.pop();
      return;
    }

    context.go(AppRoutes.unclassifiedQueue);
  }
}

class _TransactionLoadingState extends StatelessWidget {
  const _TransactionLoadingState();

  @override
  Widget build(BuildContext context) {
    return const AppScreen(
      title: 'Transaction detail',
      subtitle: 'Loading the saved draft from local storage.',
      showBackButton: true,
      children: [
        AppCard(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
            child: Center(child: CircularProgressIndicator()),
          ),
        ),
      ],
    );
  }
}

class _TransactionErrorState extends ConsumerWidget {
  const _TransactionErrorState({
    required this.transactionId,
    required this.message,
  });

  final int transactionId;
  final String message;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppScreen(
      title: 'Transaction detail',
      subtitle: 'The local draft could not be loaded.',
      showBackButton: true,
      children: [
        _InlineMessageCard(
          icon: Icons.error_outline_rounded,
          title: 'Something went wrong',
          message: message,
          tone: _MessageTone.error,
        ),
        const SizedBox(height: AppSpacing.lg),
        AppCard(
          child: SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () =>
                  ref.invalidate(transactionByIdProvider(transactionId)),
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Try again'),
            ),
          ),
        ),
      ],
    );
  }
}

class _MissingTransactionState extends StatelessWidget {
  const _MissingTransactionState({required this.transactionId});

  final int transactionId;

  @override
  Widget build(BuildContext context) {
    return AppScreen(
      title: 'Transaction detail',
      subtitle: 'The requested draft is no longer available on this device.',
      showBackButton: true,
      children: [
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Draft not found',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'This can happen if the draft was already removed or the local database changed. Transaction #$transactionId is no longer available.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: AppSpacing.lg),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => context.go(AppRoutes.unclassifiedQueue),
                  icon: const Icon(Icons.inbox_rounded),
                  label: const Text('Open queue'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SummaryEditorCard extends StatelessWidget {
  const _SummaryEditorCard({
    required this.transaction,
    required this.amountController,
    required this.merchantController,
    required this.isBusy,
  });

  final Transaction transaction;
  final TextEditingController amountController;
  final TextEditingController merchantController;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final sourceName =
        transaction.sourceAppLabel ??
        transaction.sourcePackageName ??
        'Captured notification';
    final previewText =
        transaction.rawBody ??
        transaction.rawTitle ??
        transaction.normalizedText ??
        'Review the captured transaction details below.';

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Review the essentials',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(previewText, style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: AppSpacing.lg),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              _ContextChip(icon: Icons.smartphone_rounded, label: sourceName),
              _ContextChip(
                icon: Icons.schedule_rounded,
                label: formatDateTime(
                  transaction.occurredAt ?? transaction.capturedAt,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          TextFormField(
            controller: amountController,
            enabled: !isBusy,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
            ],
            style: Theme.of(context).textTheme.headlineMedium,
            decoration: InputDecoration(
              labelText: 'Amount',
              prefixText: '${transaction.currencyCode ?? 'ETB'} ',
              hintText: '0.00',
            ),
            validator: (value) {
              if (parseAmountInputToMinor(value ?? '') == null) {
                return 'Enter a valid amount to continue.';
              }
              return null;
            },
          ),
          const SizedBox(height: AppSpacing.md),
          TextFormField(
            controller: merchantController,
            enabled: !isBusy,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: 'Merchant',
              hintText: 'Add or correct the merchant name',
            ),
          ),
        ],
      ),
    );
  }
}

class _CategorySection extends StatelessWidget {
  const _CategorySection({
    required this.categories,
    required this.isLoading,
    required this.isEnabled,
    required this.selectedCategoryId,
    required this.showValidation,
    required this.onSelected,
  });

  final List<Category> categories;
  final bool isLoading;
  final bool isEnabled;
  final int? selectedCategoryId;
  final bool showValidation;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Choose a category',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'One tap should handle most drafts.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: AppSpacing.lg),
          if (isLoading)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (categories.isEmpty)
            Text(
              'No categories are available yet.',
              style: Theme.of(context).textTheme.bodyLarge,
            )
          else
            TransactionCategoryPicker(
              categories: categories,
              selectedCategoryId: selectedCategoryId,
              enabled: isEnabled,
              onSelected: onSelected,
            ),
          if (showValidation) ...[
            const SizedBox(height: AppSpacing.md),
            Text(
              'Select a category before saving.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.error,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _NoteCard extends StatelessWidget {
  const _NoteCard({required this.controller, required this.isBusy});

  final TextEditingController controller;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Optional note', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Add a quick note if you want extra context later.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: AppSpacing.lg),
          TextFormField(
            controller: controller,
            enabled: !isBusy,
            minLines: 3,
            maxLines: 4,
            decoration: const InputDecoration(
              hintText: 'Example: shared lunch with team',
            ),
          ),
        ],
      ),
    );
  }
}

class _CapturedContextCard extends StatelessWidget {
  const _CapturedContextCard({required this.transaction});

  final Transaction transaction;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Captured context',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'The raw notification stays available for review, but it stays out of the way unless you need it.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: AppSpacing.lg),
          _ContextField(
            label: 'Normalized text',
            value:
                transaction.normalizedText ??
                transaction.rawBody ??
                'No normalized text was captured.',
          ),
          const SizedBox(height: AppSpacing.md),
          Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              tilePadding: EdgeInsets.zero,
              childrenPadding: EdgeInsets.zero,
              title: Text(
                'View raw notification details',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              subtitle: Text(
                'Title, body, subtext, source package, and reminder state.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              children: [
                const SizedBox(height: AppSpacing.md),
                _ContextField(
                  label: 'Raw title',
                  value: transaction.rawTitle ?? 'Empty',
                ),
                const SizedBox(height: AppSpacing.md),
                _ContextField(
                  label: 'Raw body',
                  value: transaction.rawBody ?? 'Empty',
                ),
                const SizedBox(height: AppSpacing.md),
                _ContextField(
                  label: 'Raw subtext',
                  value: transaction.rawSubText ?? 'Empty',
                ),
                const SizedBox(height: AppSpacing.md),
                _DetailLine(
                  label: 'Source package',
                  value: transaction.sourcePackageName ?? 'Unavailable',
                ),
                _DetailLine(
                  label: 'Reminder state',
                  value: transaction.reminderStatus,
                ),
                _DetailLine(
                  label: 'Draft state',
                  value: transaction.classificationStatus,
                  isLast: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TransactionActionBar extends StatelessWidget {
  const _TransactionActionBar({
    required this.saveLabel,
    required this.canIgnore,
    required this.isBusy,
    required this.isSaving,
    required this.isIgnoring,
    required this.onIgnore,
    required this.onSave,
  });

  final String saveLabel;
  final bool canIgnore;
  final bool isBusy;
  final bool isSaving;
  final bool isIgnoring;
  final VoidCallback? onIgnore;
  final VoidCallback? onSave;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.pageHorizontal,
          0,
          AppSpacing.pageHorizontal,
          AppSpacing.lg,
        ),
        child: AppCard(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: !canIgnore || isBusy ? null : onIgnore,
                  icon: isIgnoring
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.visibility_off_rounded),
                  label: Text(canIgnore ? 'Ignore' : 'Ignored'),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                flex: 2,
                child: FilledButton.icon(
                  onPressed: isBusy ? null : onSave,
                  icon: isSaving
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.task_alt_rounded),
                  label: Text(saveLabel),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InlineMessageCard extends StatelessWidget {
  const _InlineMessageCard({
    required this.icon,
    required this.title,
    required this.message,
    required this.tone,
  });

  final IconData icon;
  final String title;
  final String message;
  final _MessageTone tone;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final accent = switch (tone) {
      _MessageTone.warning => colorScheme.tertiary,
      _MessageTone.error => colorScheme.error,
    };

    return AppCard(
      color: accent.withValues(alpha: 0.08),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: accent.withValues(alpha: 0.16),
            child: Icon(icon, color: accent),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(message, style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OutcomeBadge extends StatelessWidget {
  const _OutcomeBadge({required this.status});

  final TransactionClassificationStatus status;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    switch (status) {
      case TransactionClassificationStatus.classified:
        return StatusBadge(
          label: 'Classified',
          icon: Icons.task_alt_rounded,
          backgroundColor: colorScheme.primaryContainer,
          foregroundColor: colorScheme.primary,
        );
      case TransactionClassificationStatus.ignored:
        return StatusBadge(
          label: 'Ignored',
          icon: Icons.visibility_off_rounded,
          backgroundColor: colorScheme.surfaceContainerHighest,
          foregroundColor: colorScheme.onSurfaceVariant,
        );
      case TransactionClassificationStatus.draft:
      case TransactionClassificationStatus.unclassified:
        return StatusBadge(
          label: 'Draft',
          icon: Icons.edit_note_rounded,
          backgroundColor: colorScheme.secondaryContainer,
          foregroundColor: colorScheme.secondary,
        );
    }
  }
}

class _ContextChip extends StatelessWidget {
  const _ContextChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: colorScheme.onSurfaceVariant),
          const SizedBox(width: 6),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 220),
            child: Text(
              label,
              style: Theme.of(context).textTheme.labelLarge,
              overflow: TextOverflow.ellipsis,
              softWrap: false,
            ),
          ),
        ],
      ),
    );
  }
}

class _ContextField extends StatelessWidget {
  const _ContextField({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(
          context,
        ).colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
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

class _DetailLine extends StatelessWidget {
  const _DetailLine({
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
        crossAxisAlignment: CrossAxisAlignment.start,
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

enum _MessageTone { warning, error }

String _titleForStatus(TransactionClassificationStatus status) {
  switch (status) {
    case TransactionClassificationStatus.classified:
      return 'Update classified expense';
    case TransactionClassificationStatus.ignored:
      return 'Ignored transaction';
    case TransactionClassificationStatus.draft:
    case TransactionClassificationStatus.unclassified:
      return 'Review draft expense';
  }
}

String _subtitleForStatus(TransactionClassificationStatus status) {
  switch (status) {
    case TransactionClassificationStatus.classified:
      return 'Adjust the category or details if this saved expense needs a correction.';
    case TransactionClassificationStatus.ignored:
      return 'This record is ignored locally. You can still classify it if you change your mind.';
    case TransactionClassificationStatus.draft:
    case TransactionClassificationStatus.unclassified:
      return 'Choose a category, make quick edits if needed, and save it in a few taps.';
  }
}

String _saveLabelForStatus(TransactionClassificationStatus status) {
  switch (status) {
    case TransactionClassificationStatus.classified:
      return 'Save changes';
    case TransactionClassificationStatus.ignored:
      return 'Classify expense';
    case TransactionClassificationStatus.draft:
    case TransactionClassificationStatus.unclassified:
      return 'Save classification';
  }
}
