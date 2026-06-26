import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/services/error_handler.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/utils/logo_urls.dart';
import '../../../data/models/subscription.dart';
import '../../../features/dashboard/providers/dashboard_provider.dart';
import '../../../shared/widgets/cg_badge.dart';
import '../../../shared/widgets/cg_card.dart';
import '../../../shared/widgets/cg_loading_shimmer.dart';
import '../../../shared/widgets/cg_snackbar.dart';
import '../widgets/action_button_row.dart';
import '../widgets/detail_stat_row.dart';
import '../widgets/price_history_chart.dart';

class SubscriptionDetailScreen extends ConsumerWidget {
  const SubscriptionDetailScreen({
    required this.subscriptionId,
    super.key,
  });

  final String subscriptionId;

  String _usageLabel(double? score) {
    if (score == null) return 'Unknown';
    if (score >= 0.7) return 'High';
    if (score >= 0.4) return 'Medium';
    return 'Low';
  }

  Color _usageColor(double? score) {
    if (score == null) return AppColors.textTertiaryLight;
    if (score >= 0.7) return AppColors.success;
    if (score >= 0.4) return AppColors.warning;
    return AppColors.error;
  }

  Color _categoryColor(String category) {
    return switch (category) {
      'streaming' => AppColors.categoryStreaming,
      'software' => AppColors.categorySoftware,
      'fitness' => AppColors.categoryFitness,
      'food' => AppColors.categoryFood,
      _ => AppColors.categoryOther,
    };
  }

  void _showCancelSheet(BuildContext context, Subscription sub) {
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) {
        final isDark = Theme.of(ctx).brightness == Brightness.dark;
        return Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl, 0, AppSpacing.xl, AppSpacing.xxl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: AppSpacing.md),
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: AppColors.errorSurface,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                ),
                child: const Icon(Icons.cancel_rounded, color: AppColors.error, size: 28),
              ),
              const SizedBox(height: AppSpacing.md),
              Text('Cancel ${sub.name}', style: AppTypography.h3),
              const SizedBox(height: AppSpacing.sm),
              if (sub.cancelUrl != null)
                Text(
                  "Visit ${sub.name}'s website to cancel your subscription:",
                  style: AppTypography.bodyMedium.copyWith(
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                  ),
                  textAlign: TextAlign.center,
                ),
              const SizedBox(height: AppSpacing.md),
              CgCard(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Text(
                  'Steps:\n'
                  '1. Go to your ${sub.name} account settings\n'
                  '2. Navigate to Subscription or Billing\n'
                  '3. Select Cancel subscription\n'
                  '4. Confirm cancellation',
                  style: AppTypography.bodySmall.copyWith(
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(ctx);
                    CgSnackbar.show(
                      context,
                      message: 'Cancel link copied — open in your browser.',
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.error,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    ),
                  ),
                  child: const Text('Open cancellation page'),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final subAsync = ref.watch(subscriptionByIdProvider(subscriptionId));
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return subAsync.when(
      loading: () => Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
            onPressed: () => context.pop(),
          ),
        ),
        body: const CgLoadingShimmer(),
      ),
      error: (e, __) => Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
            onPressed: () => context.pop(),
          ),
        ),
        body: ErrorCard(
          message: ErrorHandler.userMessage(e),
          onRetry: () => ref.invalidate(subscriptionByIdProvider(subscriptionId)),
        ),
      ),
      data: (sub) {
        if (sub == null) {
          return Scaffold(
            appBar: AppBar(
              leading: IconButton(
                icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
                onPressed: () => context.pop(),
              ),
            ),
            body: const ErrorCard(message: 'Subscription not found.'),
          );
        }

        final catColor = _categoryColor(sub.category);

        return Scaffold(
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 200,
                pinned: true,
                backgroundColor: const Color(0xFF0A1628),
                leading: Padding(
                  padding: const EdgeInsets.all(AppSpacing.xs),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                      onPressed: () => context.pop(),
                    ),
                  ),
                ),
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          const Color(0xFF0A1628),
                          const Color(0xFF0F2440),
                          catColor.withOpacity(0.3),
                        ],
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 40),
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusLg),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: Image.network(
                            LogoUrls.forSubscription(sub.name),
                            width: 60,
                            height: 60,
                            fit: BoxFit.contain,
                            errorBuilder: (_, __, ___) => Center(
                              child: Text(
                                sub.name[0],
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 26,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          sub.name,
                          style: AppTypography.h2.copyWith(color: Colors.white),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.xs,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.15),
                                borderRadius:
                                    BorderRadius.circular(AppSpacing.radiusFull),
                              ),
                              child: Text(
                                sub.category.toUpperCase(),
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.85),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            CgBadge(
                              label: sub.status.name,
                              variant: sub.status == SubscriptionStatus.active
                                  ? BadgeVariant.active
                                  : sub.status == SubscriptionStatus.paused
                                      ? BadgeVariant.paused
                                      : BadgeVariant.cancelled,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (sub.hasPriceChanged) ...[
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(AppSpacing.md),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                AppColors.error.withOpacity(isDark ? 0.15 : 0.08),
                                AppColors.errorLight.withOpacity(isDark ? 0.08 : 0.04),
                              ],
                            ),
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusMd),
                            border: Border.all(
                              color: AppColors.error.withOpacity(0.2),
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 36,
                                height: 36,
                                decoration: BoxDecoration(
                                  color: AppColors.error.withOpacity(0.15),
                                  borderRadius:
                                      BorderRadius.circular(AppSpacing.radiusSm),
                                ),
                                child: const Icon(
                                  Icons.trending_up_rounded,
                                  color: AppColors.error,
                                  size: 18,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Price increased',
                                      style: AppTypography.bodySmall.copyWith(
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.error,
                                      ),
                                    ),
                                    Text(
                                      '+${CurrencyFormatter.formatCad(sub.amountCad - (sub.previousAmountCad ?? 0))}/mo · '
                                      '+${CurrencyFormatter.formatCad((sub.amountCad - (sub.previousAmountCad ?? 0)) * 12)}/yr',
                                      style: AppTypography.caption.copyWith(
                                        color: AppColors.error.withOpacity(0.8),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                      ],
                      CgCard(
                        child: Column(
                          children: [
                            DetailStatRow(
                              label: 'Amount',
                              value: '${CurrencyFormatter.formatCad(sub.amountCad)}/mo',
                              strikethroughValue: sub.hasPriceChanged && sub.previousAmountCad != null
                                  ? CurrencyFormatter.formatCad(sub.previousAmountCad!)
                                  : null,
                            ),
                            const Divider(height: 1),
                            DetailStatRow(
                              label: 'Next charge',
                              value: DateFormatter.fullDate(sub.nextChargeDate),
                            ),
                            const Divider(height: 1),
                            DetailStatRow(
                              label: 'Card on file',
                              value: '${sub.cardBrand.toUpperCase()} ···${sub.cardLast4}',
                            ),
                            const Divider(height: 1),
                            if (sub.firstChargedDate != null) ...[
                              DetailStatRow(
                                label: 'Subscribed since',
                                value: '${DateFormatter.fullDate(sub.firstChargedDate!)} '
                                    '(${DateFormatter.yearsSince(sub.firstChargedDate!)})',
                              ),
                              const Divider(height: 1),
                            ],
                            DetailStatRow(
                              label: 'Annual cost',
                              value: CurrencyFormatter.formatCad(sub.amountCad * 12),
                            ),
                            const Divider(height: 1),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Usage score',
                                    style: AppTypography.bodyMedium.copyWith(
                                      color: isDark
                                          ? AppColors.textSecondaryDark
                                          : AppColors.textSecondaryLight,
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      SizedBox(
                                        width: 60,
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                                          child: LinearProgressIndicator(
                                            value: sub.usageScore ?? 0,
                                            backgroundColor: isDark
                                                ? AppColors.surfaceSecondaryDark
                                                : AppColors.surfaceSecondaryLight,
                                            color: _usageColor(sub.usageScore),
                                            minHeight: 6,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: AppSpacing.xs),
                                      Text(
                                        _usageLabel(sub.usageScore),
                                        style: AppTypography.caption.copyWith(
                                          fontWeight: FontWeight.w700,
                                          color: _usageColor(sub.usageScore),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      PriceHistoryChart(subscription: sub),
                      const SizedBox(height: AppSpacing.md),
                      ActionButtonRow(
                        onCancel: () => _showCancelSheet(context, sub),
                        onReminder: () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: sub.nextChargeDate.subtract(const Duration(days: 3)),
                            firstDate: DateTime.now(),
                            lastDate: DateTime.now().add(const Duration(days: 365)),
                          );
                          if (picked != null && context.mounted) {
                            CgSnackbar.show(
                              context,
                              message: 'Reminder set for ${DateFormatter.fullDate(picked)}',
                              type: SnackbarType.success,
                            );
                          }
                        },
                        onPause: () {
                          CgSnackbar.show(
                            context,
                            message: 'Tracking paused for ${sub.name}. '
                                'This does NOT pause your actual subscription.',
                          );
                        },
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Text(
                        'CardGuard helps you find cancellation options. '
                        'We cannot cancel subscriptions on your behalf.',
                        style: AppTypography.caption.copyWith(
                          color: isDark
                              ? AppColors.textTertiaryDark
                              : AppColors.textTertiaryLight,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppSpacing.xxl),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
