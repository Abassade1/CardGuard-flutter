import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';

class DetailStatRow extends StatelessWidget {
  const DetailStatRow({
    required this.label,
    required this.value,
    super.key,
    this.valueColor,
    this.strikethroughValue,
  });

  final String label;
  final String value;
  final Color? valueColor;
  final String? strikethroughValue;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: isDark ? AppColors.gray400 : AppColors.gray600,
            ),
          ),
          Row(
            children: [
              if (strikethroughValue != null) ...[
                Text(
                  strikethroughValue!,
                  style: TextStyle(
                    fontSize: 14,
                    color: isDark ? AppColors.gray400 : AppColors.gray400,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
              ],
              Text(
                value,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: valueColor ??
                      (isDark ? AppColors.white : AppColors.gray900),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
