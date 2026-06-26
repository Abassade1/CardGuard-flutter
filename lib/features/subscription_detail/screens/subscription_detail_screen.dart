import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/date_formatter.dart';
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
    if (score == null) return AppColors.gray400;
    if (score >= 0.7) return AppColors.teal600;
    if (score >= 0.4) return AppColors.amber400;
    return AppColors.coral600;
  }

  void _showCancelSheet(BuildContext context, Subscription sub) {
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
            Text('Cancel ${sub.name}', style: AppTypography.titleLarge),
            const SizedBox(height: AppSpacing.lg),
            if (sub.cancelUrl != null)
              Text(
                'Visit ${sub.name}\'s website to cancel your subscription:',
                style: AppTypography.bodyMedium,
                textAlign: TextAlign.center,
              ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Steps:\n'
              '1. Go to your ${sub.name} account settings\n'
              '2. Navigate to Subscription or Billing\n'
              '3. Select Cancel subscription\n'
              '4. Confirm cancellation',
              style: AppTypography.bodyMedium,
            ),
            const SizedBox(height: AppSpacing.xxl),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(ctx);
                  CgSnackbar.show(
                    context,
                    message: 'Cancel link copied — open in your browser.',
                    type: SnackbarType.info,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.coral600,
                  foregroundColor: AppColors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Open cancellation page'),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final subAsync = ref.watch(subscriptionByIdProvider(subscriptionId));

    return subAsync.when(
      loading: () => Scaffold(
        appBar: AppBar(),
        body: const CgLoadingShimmer(),
      ),
      error: (_, __) => Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Subscription not found.')),
      ),
      data: (sub) {
        if (sub == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const Center(child: Text('Subscription not found.')),
          );
        }

        return Scaffold(
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 180,
                pinned: true,
                backgroundColor: AppColors.teal600,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back, color: AppColors.white),
                  onPressed: () => context.pop(),
                ),
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    color: AppColors.teal600,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 40),
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: AppColors.white.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Center(
                            child: Text(
                              sub.name[0],
                              style: const TextStyle(
                                color: AppColors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          sub.name,
                          style: AppTypography.titleLarge.copyWith(
                            color: AppColors.white,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.sm,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                sub.category.toUpperCase(),
                                style: const TextStyle(
                                  color: AppColors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            CgBadge(
                              label: sub.status.name,
                              variant: sub.status ==
                                      SubscriptionStatus.active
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
                          padding: const EdgeInsets.all(AppSpacing.lg),
                          decoration: BoxDecoration(
                            color: AppColors.coral50,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.trending_up,
                                color: AppColors.coral600,
                                size: 20,
                              ),
                              const SizedBox(width: AppSpacing.md),
                              Expanded(
                                child: Text(
                                  'Price increased · '
                                  '+${CurrencyFormatter.formatCad(sub.amountCad - (sub.previousAmountCad ?? 0))}/mo · '
                                  '+${CurrencyFormatter.formatCad((sub.amountCad - (sub.previousAmountCad ?? 0)) * 12)}/yr',
                                  style: const TextStyle(
                                    color: AppColors.coral600,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                      ],
                      CgCard(
                        child: Column(
                          children: [
                            DetailStatRow(
                              label: 'Amount',
                              value:
                                  '${CurrencyFormatter.formatCad(sub.amountCad)}/mo',
                              strikethroughValue: sub.hasPriceChanged &&
                                      sub.previousAmountCad != null
                                  ? CurrencyFormatter.formatCad(
                                      sub.previousAmountCad!,
                                    )
                                  : null,
                            ),
                            const Divider(height: 1),
                            DetailStatRow(
                              label: 'Next charge',
                              value: DateFormatter.fullDate(
                                sub.nextChargeDate,
                              ),
                            ),
                            const Divider(height: 1),
                            DetailStatRow(
                              label: 'Card on file',
                              value:
                                  '${sub.cardBrand.toUpperCase()} ···${sub.cardLast4}',
                            ),
                            const Divider(height: 1),
                            if (sub.firstChargedDate != null) ...[
                              DetailStatRow(
                                label: 'Subscribed since',
                                value:
                                    '${DateFormatter.fullDate(sub.firstChargedDate!)} '
                                    '(${DateFormatter.yearsSince(sub.firstChargedDate!)})',
                              ),
                              const Divider(height: 1),
                            ],
                            DetailStatRow(
                              label: 'Annual cost',
                              value: CurrencyFormatter.formatCad(
                                sub.amountCad * 12,
                              ),
                            ),
                            const Divider(height: 1),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: AppSpacing.sm,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'AI usage score',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Theme.of(context)
                                                  .brightness ==
                                              Brightness.dark
                                          ? AppColors.gray400
                                          : AppColors.gray600,
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      SizedBox(
                                        width: 60,
                                        child:
                                            ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(4),
                                          child: LinearProgressIndicator(
                                            value: sub.usageScore ?? 0,
                                            backgroundColor:
                                                AppColors.gray100,
                                            color: _usageColor(
                                              sub.usageScore,
                                            ),
                                            minHeight: 6,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: AppSpacing.sm),
                                      Text(
                                        _usageLabel(sub.usageScore),
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                          color:
                                              _usageColor(sub.usageScore),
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
                      const SizedBox(height: AppSpacing.lg),
                      PriceHistoryChart(subscription: sub),
                      const SizedBox(height: AppSpacing.lg),
                      ActionButtonRow(
                        onCancel: () => _showCancelSheet(context, sub),
                        onReminder: () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: sub.nextChargeDate
                                .subtract(const Duration(days: 3)),
                            firstDate: DateTime.now(),
                            lastDate: DateTime.now()
                                .add(const Duration(days: 365)),
                          );
                          if (picked != null && context.mounted) {
                            CgSnackbar.show(
                              context,
                              message:
                                  'Reminder set for ${DateFormatter.fullDate(picked)}',
                              type: SnackbarType.success,
                            );
                          }
                        },
                        onPause: () {
                          CgSnackbar.show(
                            context,
                            message:
                                'Tracking paused for ${sub.name}. '
                                'This does NOT pause your actual subscription.',
                            type: SnackbarType.info,
                          );
                        },
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Text(
                        'CardGuard helps you find cancellation options. '
                        'We cannot cancel subscriptions on your behalf.',
                        style: AppTypography.bodySmall.copyWith(
                          fontSize: 11,
                          color: AppColors.gray400,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppSpacing.xxxl),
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
