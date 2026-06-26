import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';

enum SnackbarType { success, error, info }

abstract final class CgSnackbar {
  static void show(
    BuildContext context, {
    required String message,
    SnackbarType type = SnackbarType.info,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final (bg, fg, icon) = switch (type) {
      SnackbarType.success => (
          AppColors.success,
          Colors.white,
          Icons.check_circle_rounded,
        ),
      SnackbarType.error => (
          AppColors.error,
          Colors.white,
          Icons.error_rounded,
        ),
      SnackbarType.info => (
          isDark ? AppColors.surfaceElevatedDark : AppColors.textPrimaryLight,
          isDark ? AppColors.textPrimaryDark : Colors.white,
          Icons.info_rounded,
        ),
    };

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(icon, color: fg, size: 18),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: Text(
                  message,
                  style: AppTypography.bodySmall.copyWith(color: fg),
                ),
              ),
            ],
          ),
          backgroundColor: bg,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
          margin: const EdgeInsets.all(AppSpacing.md),
          elevation: 8,
          dismissDirection: DismissDirection.horizontal,
        ),
      );
  }
}
