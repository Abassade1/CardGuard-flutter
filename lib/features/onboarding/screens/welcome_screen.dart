import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../features/dashboard/providers/dashboard_provider.dart';
import '../../../shared/widgets/cg_button.dart';

class WelcomeScreen extends ConsumerWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
          child: Column(
            children: [
              const Spacer(flex: 2),
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.teal600,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(
                  Icons.shield_outlined,
                  color: AppColors.white,
                  size: 40,
                  semanticLabel: 'CardGuard logo',
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                'CardGuard',
                style: AppTypography.displayLarge.copyWith(
                  color: AppColors.teal900,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'See every subscription.\nControl every charge.',
                style: AppTypography.bodyMedium.copyWith(
                  fontSize: 16,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              const Spacer(flex: 3),
              CgButton(
                label: 'Connect my bank',
                onPressed: () => context.go('/onboarding/connect'),
              ),
              const SizedBox(height: AppSpacing.md),
              CgButton(
                label: 'Browse demo',
                variant: CgButtonVariant.ghost,
                onPressed: () {
                  ref.read(onboardingCompleteProvider.notifier).state = true;
                  context.go('/dashboard');
                },
              ),
              const SizedBox(height: AppSpacing.xxxl),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                child: Text(
                  'Read-only access · Canadian data residency · '
                  'PIPEDA compliant',
                  style: AppTypography.bodySmall.copyWith(fontSize: 11),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),
            ],
          ),
        ),
      ),
    );
  }
}
