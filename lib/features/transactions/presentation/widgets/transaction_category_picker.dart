import 'package:expense_tracker/app/theme/app_spacing.dart';
import 'package:expense_tracker/core/database/app_database.dart';
import 'package:expense_tracker/features/categories/presentation/category_visuals.dart';
import 'package:expense_tracker/shared/widgets/app_card.dart';
import 'package:flutter/material.dart';

class TransactionCategoryPicker extends StatelessWidget {
  const TransactionCategoryPicker({
    super.key,
    required this.categories,
    required this.selectedCategoryId,
    required this.onSelected,
    this.enabled = true,
  });

  final List<Category> categories;
  final int? selectedCategoryId;
  final ValueChanged<int> onSelected;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    if (categories.isEmpty) {
      return const SizedBox.shrink();
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final useSingleColumn = constraints.maxWidth < 380;
        final itemWidth = useSingleColumn
            ? constraints.maxWidth
            : (constraints.maxWidth - AppSpacing.md) / 2;

        return Wrap(
          spacing: AppSpacing.md,
          runSpacing: AppSpacing.md,
          children: [
            for (final category in categories)
              SizedBox(
                width: itemWidth,
                child: _CategoryOption(
                  category: category,
                  isSelected: category.id == selectedCategoryId,
                  enabled: enabled,
                  onTap: () => onSelected(category.id),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _CategoryOption extends StatelessWidget {
  const _CategoryOption({
    required this.category,
    required this.isSelected,
    required this.enabled,
    required this.onTap,
  });

  final Category category;
  final bool isSelected;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final categoryColor = colorFromCategoryValue(category.colorValue);
    final foreground = isSelected
        ? colorScheme.onPrimaryContainer
        : colorScheme.onSurface;

    return Opacity(
      opacity: enabled ? 1 : 0.55,
      child: AppCard(
        onTap: enabled ? onTap : null,
        padding: const EdgeInsets.all(16),
        color: isSelected ? colorScheme.primaryContainer : colorScheme.surface,
        child: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: categoryColor.withValues(alpha: 0.18),
              child: Icon(
                iconForCategoryName(category.iconName),
                color: categoryColor,
                size: 18,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                category.name,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: foreground,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Icon(
              isSelected
                  ? Icons.check_circle_rounded
                  : Icons.radio_button_unchecked_rounded,
              color: isSelected ? colorScheme.primary : colorScheme.outline,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
