import 'package:expense_tracker/app/providers.dart';
import 'package:expense_tracker/app/theme/app_color_tokens.dart';
import 'package:expense_tracker/app/theme/app_spacing.dart';
import 'package:expense_tracker/core/navigation/app_routes.dart';
import 'package:expense_tracker/features/categories/presentation/category_visuals.dart';
import 'package:expense_tracker/features/onboarding/presentation/widgets/onboarding_progress_dots.dart';
import 'package:expense_tracker/features/onboarding/presentation/widgets/onboarding_step_card.dart';
import 'package:expense_tracker/features/source_apps/presentation/widgets/source_app_selection_panel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  late final PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _advanceOrFinish() async {
    if (_currentPage == 4) {
      await ref.read(appPreferencesRepositoryProvider).completeOnboarding();
      if (mounted) {
        context.go(AppRoutes.dashboard);
      }
      return;
    }

    await _pageController.nextPage(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final categories =
        ref.watch(activeCategoriesProvider).valueOrNull ?? const [];
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    final pages = <Widget>[
      OnboardingStepCard(
        eyebrow: 'Step 1',
        title: 'Capture expenses before they disappear',
        description:
            'The app turns bank and wallet notifications into draft expenses so you can classify them while the context is still fresh.',
        icon: Icons.bolt_rounded,
        child: Wrap(
          spacing: 12,
          runSpacing: 12,
          children: const [
            _FeatureChip(
              icon: Icons.receipt_long_rounded,
              label: 'Fast capture',
            ),
            _FeatureChip(
              icon: Icons.touch_app_rounded,
              label: 'One-hand review',
            ),
            _FeatureChip(
              icon: Icons.offline_bolt_rounded,
              label: 'Offline first',
            ),
          ],
        ),
      ),
      OnboardingStepCard(
        eyebrow: 'Step 2',
        title: 'Your data stays on this phone',
        description:
            'Drafts, categories, and settings live in a local SQLite database. No backend, sync layer, or cloud account is required for the MVP.',
        icon: Icons.lock_rounded,
        child: Column(
          children: const [
            _InfoRow(
              icon: Icons.cloud_off_rounded,
              title: 'No cloud dependency',
              description: 'Everything works from local storage first.',
            ),
            SizedBox(height: 12),
            _InfoRow(
              icon: Icons.visibility_off_rounded,
              title: 'Privacy by default',
              description:
                  'Sensitive notification content is not sent anywhere.',
            ),
          ],
        ),
      ),
      OnboardingStepCard(
        eyebrow: 'Step 3',
        title: 'Notification access has one job',
        description:
            'Android notification access is used only to observe selected source apps, normalize supported alerts, and prepare them for the later parsing flow.',
        icon: Icons.notifications_active_rounded,
        child: Column(
          children: const [
            _InfoRow(
              icon: Icons.filter_alt_rounded,
              title: 'Only supported finance apps',
              description: 'The bridge will filter to selected package names.',
            ),
            SizedBox(height: 12),
            _InfoRow(
              icon: Icons.save_rounded,
              title: 'Persist first',
              description:
                  'Draft transactions are stored before any prompt appears.',
            ),
          ],
        ),
      ),
      OnboardingStepCard(
        eyebrow: 'Step 4',
        title: 'Pick the finance apps to monitor',
        description:
            'Choose the apps whose notifications should be processed. Only these selected package names will pass through the monitored-source whitelist.',
        icon: Icons.apps_rounded,
        child: const SourceAppSelectionPanel(),
      ),
      OnboardingStepCard(
        eyebrow: 'Step 5',
        title: 'Start with sensible category presets',
        description:
            'The app seeds a default set of expense categories so classification is quick from day one. You can extend or customize them in later phases.',
        icon: Icons.category_rounded,
        child: Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final category in categories)
              Chip(
                avatar: Icon(
                  iconForCategoryName(category.iconName),
                  size: 18,
                  color: colorFromCategoryValue(category.colorValue),
                ),
                label: Text(category.name),
              ),
          ],
        ),
      ),
    ];

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColorTokens.background, AppColorTokens.backgroundAlt],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.pageHorizontal,
              AppSpacing.xl,
              AppSpacing.pageHorizontal,
              AppSpacing.xl,
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.surface.withValues(alpha: 0.92),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.receipt_long_rounded,
                            color: colorScheme.primary,
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Expense Tracker setup',
                            style: textTheme.labelLarge?.copyWith(
                              color: colorScheme.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${_currentPage + 1}/5',
                      style: textTheme.labelLarge?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xl),
                Expanded(
                  child: PageView(
                    controller: _pageController,
                    onPageChanged: (page) {
                      setState(() {
                        _currentPage = page;
                      });
                    },
                    children: pages,
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                OnboardingProgressDots(
                  count: pages.length,
                  currentIndex: _currentPage,
                ),
                const SizedBox(height: AppSpacing.xl),
                Row(
                  children: [
                    if (_currentPage > 0) ...[
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            _pageController.previousPage(
                              duration: const Duration(milliseconds: 240),
                              curve: Curves.easeOutCubic,
                            );
                          },
                          child: const Text('Back'),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                    ],
                    Expanded(
                      flex: 2,
                      child: FilledButton(
                        onPressed: _advanceOrFinish,
                        child: Text(
                          _currentPage == 4 ? 'Finish setup' : 'Continue',
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FeatureChip extends StatelessWidget {
  const _FeatureChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: colorScheme.primary),
          const SizedBox(width: 8),
          Text(label),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: colorScheme.primary),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: textTheme.titleMedium),
              const SizedBox(height: 4),
              Text(
                description,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
