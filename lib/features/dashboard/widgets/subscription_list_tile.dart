import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/utils/logo_urls.dart';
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
      'streaming' => AppColors.categoryStreaming,
      'software' => AppColors.categorySoftware,
      'fitness' => AppColors.categoryFitness,
      'food' => AppColors.categoryFood,
      _ => AppColors.categoryOther,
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
    final logoUrl = LogoUrls.forSubscription(subscription.name);

    return Semantics(
      button: true,
      label: '${subscription.name}, '
          '${CurrencyFormatter.semanticCad(subscription.amountCad)} '
          'per month',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            child: Row(
              children: [
                // Logo
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.surfaceSecondaryDark
                        : AppColors.surfaceSecondaryLight,
                    borderRadius:
                        BorderRadius.circular(AppSpacing.radiusMd),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: ClipRRect(
                    borderRadius:
                        BorderRadius.circular(AppSpacing.radiusMd),
                    child: Image.network(
                      logoUrl,
                      width: 44,
                      height: 44,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              color.withOpacity(0.15),
                              color.withOpacity(0.05),
                            ],
                          ),
                        ),
                        child: Center(
                          child: Text(
                            subscription.name[0].toUpperCase(),
                            style: TextStyle(
                              color: color,
                              fontWeight: FontWeight.w800,
                              fontSize: 17,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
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
                                right: AppSpacing.xxs,
                              ),
                              decoration: const BoxDecoration(
                                color: AppColors.error,
                                shape: BoxShape.circle,
                              ),
                            ),
                          Flexible(
                            child: Text(
                              subscription.name,
                              style: AppTypography.bodyMedium.copyWith(
                                fontWeight: FontWeight.w600,
                                color: isDark
                                    ? AppColors.textPrimaryDark
                                    : AppColors.textPrimaryLight,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          if (subscription.isGhostSub)
                            const CgBadge(
                              label: 'Ghost',
                              variant: BadgeVariant.ghost,
                            )
                          else
                            CgBadge(
                              label: subscription.status.name,
                              variant:
                                  _statusVariant(subscription.status),
                            ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${subscription.cardBrand.toUpperCase()} ···${subscription.cardLast4} · '
                        '${DateFormatter.daysUntil(subscription.nextChargeDate)}',
                        style: AppTypography.caption.copyWith(
                          color: isDark
                              ? AppColors.textTertiaryDark
                              : AppColors.textTertiaryLight,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.xs),
                Text(
                  CurrencyFormatter.formatCad(subscription.amountCad),
                  style: AppTypography.bodyMedium.copyWith(
                    fontWeight: FontWeight.w700,
                    color: isDark
                        ? AppColors.textPrimaryDark
                        : AppColors.textPrimaryLight,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
