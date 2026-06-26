import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/cg_button.dart';
import '../widgets/bank_logo_grid.dart';

class BankConnectScreen extends StatelessWidget {
  const BankConnectScreen({super.key});

  void _showBankSheet(BuildContext context, String bankName) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.gray100,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: AppSpacing.xxl),
            Icon(
              Icons.lock_outlined,
              size: 40,
              color: AppColors.teal600,
              semanticLabel: 'Secure connection',
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'Connect to $bankName',
              style: AppTypography.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'You authenticate directly with your bank. '
              'CardGuard never sees your login credentials.',
              style: AppTypography.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.xxl),
            CgButton(
              label: 'Continue securely',
              onPressed: () {
                Navigator.pop(ctx);
                context.go('/onboarding/complete');
              },
            ),
            const SizedBox(height: AppSpacing.lg),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/onboarding'),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.lg),
              Text('Choose your bank', style: AppTypography.displayLarge),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'We use Plaid to securely read your transaction history.',
                style: AppTypography.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.xxl),
              BankLogoGrid(
                onBankSelected: (name) => _showBankSheet(context, name),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xxl),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.verified_user_outlined,
                      size: 14,
                      color: AppColors.gray400,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Text(
                      'Secured by Plaid · SOC 2 Type II certified',
                      style: AppTypography.bodySmall.copyWith(fontSize: 11),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xxl),
                child: Text(
                  'CardGuard uses read-only access to your transaction '
                  'history. We never store your banking password, full card '
                  'number, or security codes. Your data is stored in Canada '
                  'in compliance with PIPEDA.',
                  style: AppTypography.bodySmall.copyWith(
                    fontSize: 10,
                    color: AppColors.gray400,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
