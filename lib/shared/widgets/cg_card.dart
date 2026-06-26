import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';

class CgCard extends StatelessWidget {
  const CgCard({
    required this.child,
    super.key,
    this.padding,
    this.color,
    this.borderColor,
    this.onTap,
    this.gradient,
    this.shadow = false,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final Color? color;
  final Color? borderColor;
  final VoidCallback? onTap;
  final Gradient? gradient;
  final bool shadow;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final effectiveColor = color ??
        (isDark ? AppColors.surfaceDark : AppColors.surfaceLight);
    final effectiveBorder = borderColor ??
        (isDark ? AppColors.borderDark : AppColors.borderLight);

    final card = AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: padding ?? AppSpacing.cardPadding,
      decoration: BoxDecoration(
        color: gradient == null ? effectiveColor : null,
        gradient: gradient,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: gradient == null
            ? Border.all(color: effectiveBorder, width: 0.5)
            : null,
        boxShadow: shadow
            ? [
                BoxShadow(
                  color: (isDark ? Colors.black : AppColors.primary)
                      .withOpacity(isDark ? 0.3 : 0.06),
                  blurRadius: 20,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: child,
    );

    if (onTap != null) {
      return GestureDetector(onTap: onTap, child: card);
    }
    return card;
  }
}
