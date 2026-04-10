import 'package:expense_tracker/app/theme/app_spacing.dart';
import 'package:expense_tracker/shared/widgets/app_card.dart';
import 'package:flutter/material.dart';

class OnboardingStepCard extends StatelessWidget {
  const OnboardingStepCard({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.description,
    required this.icon,
    this.child,
  });

  final String eyebrow;
  final String title;
  final String description;
  final IconData icon;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AppCard(
      color: colorScheme.surface.withValues(alpha: 0.96),
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(icon, color: colorScheme.primary, size: 30),
            ),
            const SizedBox(height: AppSpacing.xl),
            Text(
              eyebrow.toUpperCase(),
              style: textTheme.labelLarge?.copyWith(
                color: colorScheme.primary,
                letterSpacing: 0.8,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(title, style: textTheme.headlineMedium),
            const SizedBox(height: AppSpacing.md),
            Text(
              description,
              style: textTheme.bodyLarge?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            if (child != null) ...[
              const SizedBox(height: AppSpacing.xl),
              child!,
            ],
          ],
        ),
      ),
    );
  }
}
