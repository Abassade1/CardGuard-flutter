import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../data/models/alert.dart';

class AlertListTile extends StatelessWidget {
  const AlertListTile({
    required this.alert,
    required this.onTap,
    super.key,
  });

  final Alert alert;
  final VoidCallback onTap;

  (Color, IconData) _typeVisual() {
    if (alert.isRead) return (AppColors.textTertiaryLight, Icons.circle);
    return switch (alert.type) {
      AlertType.priceIncrease => (AppColors.error, Icons.trending_up_rounded),
      AlertType.ghostSub => (AppColors.warning, Icons.visibility_off_rounded),
      AlertType.renewalUpcoming => (AppColors.info, Icons.schedule_rounded),
      AlertType.duplicate => (AppColors.categoryStreaming, Icons.copy_rounded),
      AlertType.newDetected => (AppColors.success, Icons.add_circle_rounded),
    };
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final (color, icon) = _typeVisual();

    return Semantics(
      button: true,
      label: '${alert.isRead ? "" : "Unread, "}${alert.title}',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.sm,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: color.withOpacity(alert.isRead ? 0.05 : 0.1),
                    borderRadius:
                        BorderRadius.circular(AppSpacing.radiusSm),
                  ),
                  child: Icon(
                    alert.isRead ? Icons.circle : icon,
                    size: alert.isRead ? 6 : 16,
                    color: color.withOpacity(alert.isRead ? 0.3 : 1),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        alert.title,
                        style: AppTypography.bodyMedium.copyWith(
                          fontWeight: alert.isRead
                              ? FontWeight.w400
                              : FontWeight.w600,
                          color: isDark
                              ? AppColors.textPrimaryDark
                              : AppColors.textPrimaryLight,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        alert.body,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.bodySmall.copyWith(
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
                  DateFormatter.relative(alert.createdAt),
                  style: AppTypography.caption.copyWith(
                    color: isDark
                        ? AppColors.textTertiaryDark
                        : AppColors.textTertiaryLight,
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
