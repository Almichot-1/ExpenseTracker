import 'package:expense_tracker/app/bootstrap/app_startup_state.dart';
import 'package:expense_tracker/app/providers.dart';
import 'package:expense_tracker/app/theme/app_color_tokens.dart';
import 'package:expense_tracker/app/theme/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AppSplashScreen extends ConsumerWidget {
  const AppSplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final startupState = ref.watch(appStartupCoordinatorProvider).state;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColorTokens.background, AppColorTokens.backgroundAlt],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: -120,
              right: -80,
              child: Container(
                width: 280,
                height: 280,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colorScheme.primary.withValues(alpha: 0.08),
                ),
              ),
            ),
            Positioned(
              bottom: -100,
              left: -30,
              child: Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colorScheme.tertiary.withValues(alpha: 0.08),
                ),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Spacer(),
                    Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        color: colorScheme.primary,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: colorScheme.primary.withValues(alpha: 0.18),
                            blurRadius: 28,
                            offset: const Offset(0, 14),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.receipt_long_rounded,
                        color: Colors.white,
                        size: 34,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    Text('Expense Tracker', style: textTheme.displaySmall),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      _messageForState(startupState),
                      style: textTheme.bodyLarge?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xxl),
                    if (startupState.isFailure) ...[
                      FilledButton.icon(
                        onPressed: () {
                          ref.read(appStartupCoordinatorProvider).retry();
                        },
                        icon: const Icon(Icons.refresh_rounded),
                        label: const Text('Retry startup'),
                      ),
                    ] else ...[
                      const LinearProgressIndicator(minHeight: 4),
                    ],
                    const Spacer(),
                    Text(
                      'Local-first foundation. Offline by default.',
                      style: textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _messageForState(AppStartupState state) {
    if (state.isFailure) {
      return 'We could not prepare the local workspace. Retry to rebuild the app state.';
    }

    return 'Preparing your local database, default categories, and app routing.';
  }
}
