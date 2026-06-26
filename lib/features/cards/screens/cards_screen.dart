import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../features/dashboard/providers/dashboard_provider.dart';
import '../../../shared/widgets/cg_app_bar.dart';
import '../../../shared/widgets/cg_button.dart';
import '../../../shared/widgets/cg_loading_shimmer.dart';
import '../../../shared/widgets/cg_snackbar.dart';
import '../widgets/card_chip_widget.dart';

class CardsScreen extends ConsumerWidget {
  const CardsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cardsAsync = ref.watch(cardsProvider);

    return Scaffold(
      appBar: const CgAppBar(title: 'Cards'),
      body: cardsAsync.when(
        loading: () => const CgLoadingShimmer(itemCount: 2),
        error: (_, __) => const Center(
          child: Text('Could not load cards.'),
        ),
        data: (cards) => ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            ...cards.map(
              (card) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                child: CardChipWidget(
                  card: card,
                  onViewSubs: () {
                    CgSnackbar.show(
                      context,
                      message:
                          'Showing subscriptions on ···${card.last4}',
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            CgButton(
              label: 'Add another card',
              variant: CgButtonVariant.secondary,
              icon: Icons.add,
              onPressed: () {
                CgSnackbar.show(
                  context,
                  message: 'Bank connect flow would open here.',
                );
              },
            ),
            const SizedBox(height: AppSpacing.xxl),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Text(
                'CardGuard stores only your transaction history, '
                'not your card numbers.',
                style: AppTypography.bodySmall.copyWith(
                  fontSize: 11,
                  color: AppColors.gray400,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: AppSpacing.xxxl),
          ],
        ),
      ),
    );
  }
}
