import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';

class ProgressStepper extends StatelessWidget {
  const ProgressStepper({
    required this.total,
    required this.current,
    super.key,
  });

  final int total;
  final int current;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      children: List.generate(total, (i) {
        final isActive = i <= current;
        return Expanded(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: 3,
            margin: EdgeInsets.only(
              right: i < total - 1 ? AppSpacing.xxs : 0,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
              gradient: isActive
                  ? const LinearGradient(
                      colors: [AppColors.primary, AppColors.primaryLight],
                    )
                  : null,
              color: isActive
                  ? null
                  : (isDark
                      ? AppColors.surfaceSecondaryDark
                      : AppColors.surfaceSecondaryLight),
            ),
          ),
        );
      }),
    );
  }
}
