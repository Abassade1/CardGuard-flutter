import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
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

  Color _dotColor() {
    if (alert.isRead) return AppColors.gray400;
    return switch (alert.type) {
      AlertType.priceIncrease || AlertType.ghostSub => AppColors.coral600,
      AlertType.renewalUpcoming => AppColors.amber400,
      AlertType.newDetected || AlertType.duplicate => AppColors.blue600,
    };
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Semantics(
      button: true,
      label: '${alert.isRead ? "" : "Unread, "}${alert.title}',
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _dotColor(),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      alert.title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight:
                            alert.isRead ? FontWeight.w400 : FontWeight.w600,
                        color: isDark ? AppColors.white : AppColors.gray900,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      alert.body,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        color: isDark ? AppColors.gray400 : AppColors.gray600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(
                DateFormatter.relative(alert.createdAt),
                style: TextStyle(
                  fontSize: 11,
                  color: isDark ? AppColors.gray400 : AppColors.gray400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
