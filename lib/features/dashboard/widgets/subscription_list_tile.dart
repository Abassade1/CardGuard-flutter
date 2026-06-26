import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../data/models/subscription.dart';
import '../../../shared/widgets/cg_badge.dart';

class SubscriptionListTile extends StatelessWidget {
  const SubscriptionListTile({
    required this.subscription,
    required this.onTap,
    this.hasUnreadAlert = false,
    super.key,
  });

  final Subscription subscription;
  final VoidCallback onTap;
  final bool hasUnreadAlert;

  Color _categoryColor(String category) {
    return switch (category) {
      'streaming' => AppColors.purple600,
      'software' => AppColors.blue600,
      'fitness' => AppColors.teal600,
      'food' => AppColors.amber400,
      _ => AppColors.gray600,
    };
  }

  BadgeVariant _statusVariant(SubscriptionStatus status) {
    return switch (status) {
      SubscriptionStatus.active => BadgeVariant.active,
      SubscriptionStatus.paused => BadgeVariant.paused,
      SubscriptionStatus.cancelled => BadgeVariant.cancelled,
    };
  }

  @override
  Widget build(BuildContext context) {
    final color = _categoryColor(subscription.category);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Semantics(
      button: true,
      label: '${subscription.name}, '
          '${CurrencyFormatter.semanticCad(subscription.amountCad)} '
          'per month',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    subscription.name[0].toUpperCase(),
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        if (hasUnreadAlert)
                          Container(
                            width: 6,
                            height: 6,
                            margin: const EdgeInsets.only(
                              right: AppSpacing.xs,
                            ),
                            decoration: const BoxDecoration(
                              color: AppColors.coral600,
                              shape: BoxShape.circle,
                            ),
                          ),
                        Flexible(
                          child: Text(
                            subscription.name,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              color: isDark
                                  ? AppColors.white
                                  : AppColors.gray900,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        if (subscription.isGhostSub)
                          const CgBadge(
                            label: 'Ghost',
                            variant: BadgeVariant.ghost,
                          )
                        else
                          CgBadge(
                            label: subscription.status.name,
                            variant: _statusVariant(subscription.status),
                          ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${subscription.cardBrand.toUpperCase()} ···${subscription.cardLast4} · '
                      '${DateFormatter.daysUntil(subscription.nextChargeDate)}',
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark ? AppColors.gray400 : AppColors.gray600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(
                CurrencyFormatter.formatCad(subscription.amountCad),
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: isDark ? AppColors.white : AppColors.gray900,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
