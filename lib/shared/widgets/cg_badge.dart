import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';

enum BadgeVariant { active, paused, cancelled, ghost, priceChange }

class CgBadge extends StatelessWidget {
  const CgBadge({
    required this.label,
    required this.variant,
    super.key,
  });

  final String label;
  final BadgeVariant variant;

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = switch (variant) {
      BadgeVariant.active => (AppColors.successSurface, AppColors.success),
      BadgeVariant.paused => (AppColors.infoSurface, AppColors.info),
      BadgeVariant.cancelled => (AppColors.surfaceSecondaryLight, AppColors.textTertiaryLight),
      BadgeVariant.ghost => (AppColors.warningSurface, AppColors.warning),
      BadgeVariant.priceChange => (AppColors.errorSurface, AppColors.error),
    };

    return Semantics(
      label: label,
      child: Container(
        height: 22,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
        ),
        child: Center(
          child: Text(
            label.toUpperCase(),
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: fg,
              letterSpacing: 0.6,
            ),
          ),
        ),
      ),
    );
  }
}
