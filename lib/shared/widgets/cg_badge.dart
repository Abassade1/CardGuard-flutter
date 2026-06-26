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
      BadgeVariant.active => (AppColors.teal50, AppColors.teal600),
      BadgeVariant.paused => (AppColors.blue50, AppColors.blue600),
      BadgeVariant.cancelled => (AppColors.gray50, AppColors.gray600),
      BadgeVariant.ghost => (AppColors.amber50, AppColors.amber400),
      BadgeVariant.priceChange => (AppColors.coral50, AppColors.coral600),
    };

    return Semantics(
      label: label,
      child: Container(
        height: 20,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            label.toUpperCase(),
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: fg,
              letterSpacing: 0.5,
            ),
          ),
        ),
      ),
    );
  }
}
