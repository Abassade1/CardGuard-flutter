import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

enum SnackbarType { success, error, info }

abstract final class CgSnackbar {
  static void show(
    BuildContext context, {
    required String message,
    SnackbarType type = SnackbarType.info,
  }) {
    final (bg, fg) = switch (type) {
      SnackbarType.success => (AppColors.teal50, AppColors.teal600),
      SnackbarType.error => (AppColors.coral50, AppColors.coral600),
      SnackbarType.info => (AppColors.blue50, AppColors.blue600),
    };

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message, style: TextStyle(color: fg)),
          backgroundColor: bg,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          margin: const EdgeInsets.all(16),
        ),
      );
  }
}
