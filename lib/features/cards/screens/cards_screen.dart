import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../data/models/card_on_file.dart';
import '../../../features/dashboard/providers/dashboard_provider.dart';
import '../../../core/services/error_handler.dart';
import '../../../shared/widgets/cg_button.dart';
import '../../../shared/widgets/cg_loading_shimmer.dart';
import '../../../shared/widgets/cg_snackbar.dart';
import '../widgets/card_chip_widget.dart';

class CardsScreen extends ConsumerWidget {
  const CardsScreen({super.key});

  void _showAddCardSheet(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    String? selectedBank;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.xl,
            0,
            AppSpacing.xl,
            MediaQuery.of(ctx).viewInsets.bottom + AppSpacing.xxl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: AppSpacing.md),
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primary, AppColors.primaryLight],
                  ),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                ),
                child: const Icon(Icons.add_card_rounded,
                    color: Colors.white, size: 26),
              ),
              const SizedBox(height: AppSpacing.md),
              Text('Add a Card', style: AppTypography.h3),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Connect your bank to detect subscriptions on a new card.',
                style: AppTypography.bodyMedium.copyWith(
                  color: isDark
                      ? AppColors.textSecondaryDark
                      : AppColors.textSecondaryLight,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.lg),
              ...[
                _BankOption('TD Bank', const Color(0xFF34A853)),
                _BankOption('RBC', const Color(0xFF003DA5)),
                _BankOption('Scotiabank', const Color(0xFFEC111A)),
                _BankOption('BMO', const Color(0xFF0075BE)),
                _BankOption('CIBC', const Color(0xFF8B0000)),
              ].map(
                (bank) => Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                  child: GestureDetector(
                    onTap: () =>
                        setSheetState(() => selectedBank = bank.name),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.sm,
                      ),
                      decoration: BoxDecoration(
                        color: selectedBank == bank.name
                            ? AppColors.primary.withOpacity(0.08)
                            : (isDark
                                ? AppColors.surfaceSecondaryDark
                                : AppColors.surfaceSecondaryLight),
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusMd),
                        border: Border.all(
                          color: selectedBank == bank.name
                              ? AppColors.primary.withOpacity(0.3)
                              : Colors.transparent,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: bank.color.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusSm,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                bank.name.substring(0, 2).toUpperCase(),
                                style: TextStyle(
                                  color: bank.color,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Text(
                            bank.name,
                            style: AppTypography.bodyMedium.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Spacer(),
                          if (selectedBank == bank.name)
                            const Icon(Icons.check_circle_rounded,
                                color: AppColors.primary, size: 20),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              CgButton(
                label: 'Connect Bank',
                onPressed: selectedBank == null
                    ? null
                    : () async {
                        Navigator.pop(ctx);
                        final newCard = CardOnFile(
                          id: 'card_${DateTime.now().millisecondsSinceEpoch}',
                          last4: '7890',
                          brand: 'visa',
                          bankName: selectedBank!,
                          activeSubCount: 0,
                          monthlyTotalCad: 0,
                          linkedAt: DateTime.now(),
                        );
                        await ref
                            .read(cardRepositoryProvider)
                            .addCard(newCard);
                        ref.invalidate(cardsProvider);
                        if (context.mounted) {
                          CgSnackbar.show(
                            context,
                            message:
                                '$selectedBank card added successfully.',
                            type: SnackbarType.success,
                          );
                        }
                      },
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'You authenticate directly with your bank. '
                'CardGuard never sees your login credentials.',
                style: AppTypography.caption.copyWith(
                  color: isDark
                      ? AppColors.textTertiaryDark
                      : AppColors.textTertiaryLight,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.md),
            ],
          ),
        ),
      ),
    );
  }

  void _confirmRemoveCard(
    BuildContext context,
    WidgetRef ref,
    CardOnFile card,
  ) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        ),
        title: Text('Remove ${card.bankName} ···${card.last4}?'),
        content: Text(
          'This will unlink the card and stop tracking '
          '${card.activeSubCount} subscription${card.activeSubCount != 1 ? 's' : ''} on it. '
          'You can reconnect anytime.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(ctx);
              await ref.read(cardRepositoryProvider).removeCard(card.id);
              ref.invalidate(cardsProvider);
              if (context.mounted) {
                CgSnackbar.show(
                  context,
                  message: '${card.bankName} card removed.',
                  type: SnackbarType.success,
                );
              }
            },
            child: const Text('Remove',
                style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cardsAsync = ref.watch(cardsProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: cardsAsync.when(
          loading: () => const CgLoadingShimmer(itemCount: 2),
          error: (e, __) => ErrorCard(
              message: ErrorHandler.userMessage(e),
              onRetry: () => ref.invalidate(cardsProvider),
            ),
          data: (cards) => ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.md,
              AppSpacing.lg,
              AppSpacing.xxl,
            ),
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Cards', style: AppTypography.h2),
                      const SizedBox(height: 2),
                      Text(
                        '${cards.length} linked card${cards.length != 1 ? 's' : ''}',
                        style: AppTypography.caption.copyWith(
                          color: isDark
                              ? AppColors.textTertiaryDark
                              : AppColors.textTertiaryLight,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.primary, AppColors.primaryLight],
                      ),
                      borderRadius:
                          BorderRadius.circular(AppSpacing.radiusMd),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.25),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => _showAddCardSheet(context, ref),
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusMd),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSpacing.md,
                            vertical: AppSpacing.xs,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.add_rounded,
                                  color: Colors.white, size: 18),
                              SizedBox(width: 4),
                              Text(
                                'Add',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              if (cards.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.xxxl),
                  child: Column(
                    children: [
                      Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.surfaceSecondaryDark
                              : AppColors.surfaceSecondaryLight,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.credit_card_off_rounded,
                            size: 32,
                            color: isDark
                                ? AppColors.textTertiaryDark
                                : AppColors.textTertiaryLight),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text('No cards linked',
                          style: AppTypography.h4),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'Connect your bank to start tracking subscriptions.',
                        style: AppTypography.bodyMedium.copyWith(
                          color: isDark
                              ? AppColors.textSecondaryDark
                              : AppColors.textSecondaryLight,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      CgButton(
                        label: 'Add Your First Card',
                        fullWidth: false,
                        onPressed: () =>
                            _showAddCardSheet(context, ref),
                      ),
                    ],
                  ),
                )
              else
                ...cards.asMap().entries.map(
                      (e) => Padding(
                        padding:
                            const EdgeInsets.only(bottom: AppSpacing.md),
                        child: Dismissible(
                          key: ValueKey(e.value.id),
                          direction: DismissDirection.endToStart,
                          confirmDismiss: (_) async {
                            _confirmRemoveCard(context, ref, e.value);
                            return false;
                          },
                          background: Container(
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.only(
                                right: AppSpacing.xl),
                            decoration: BoxDecoration(
                              color: AppColors.errorSurface,
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusXl,
                              ),
                            ),
                            child: const Icon(
                              Icons.delete_rounded,
                              color: AppColors.error,
                            ),
                          ),
                          child: CardChipWidget(
                            card: e.value,
                            onViewSubs: () {
                              CgSnackbar.show(context,
                                  message:
                                      'Showing subscriptions on ···${e.value.last4}');
                            },
                            onRemove: () =>
                                _confirmRemoveCard(context, ref, e.value),
                          )
                              .animate()
                              .fadeIn(
                                delay: Duration(
                                    milliseconds: 100 * e.key),
                                duration: 400.ms,
                              )
                              .slideY(begin: 0.05, end: 0),
                        ),
                      ),
                    ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                'CardGuard stores only your transaction history, '
                'not your card numbers.',
                style: AppTypography.caption.copyWith(
                  color: isDark
                      ? AppColors.textTertiaryDark
                      : AppColors.textTertiaryLight,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BankOption {
  const _BankOption(this.name, this.color);
  final String name;
  final Color color;
}
