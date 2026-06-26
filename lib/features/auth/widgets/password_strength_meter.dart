import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';

class PasswordStrengthMeter extends StatelessWidget {
  const PasswordStrengthMeter({required this.password, super.key});

  final String password;

  double get _strength {
    if (password.isEmpty) return 0;
    var score = 0.0;
    if (password.length >= 8) score += 0.25;
    if (password.length >= 12) score += 0.15;
    if (RegExp('[A-Z]').hasMatch(password)) score += 0.2;
    if (RegExp('[0-9]').hasMatch(password)) score += 0.2;
    if (RegExp('[!@#\$%^&*(),.?":{}|<>]').hasMatch(password)) score += 0.2;
    return score.clamp(0.0, 1.0);
  }

  String get _label {
    final s = _strength;
    if (s == 0) return '';
    if (s < 0.3) return 'Weak';
    if (s < 0.6) return 'Fair';
    if (s < 0.85) return 'Good';
    return 'Strong';
  }

  Color get _color {
    final s = _strength;
    if (s < 0.3) return AppColors.error;
    if (s < 0.6) return AppColors.warning;
    if (s < 0.85) return AppColors.primary;
    return AppColors.success;
  }

  @override
  Widget build(BuildContext context) {
    if (password.isEmpty) return const SizedBox.shrink();

    return Column(
      children: [
        const SizedBox(height: AppSpacing.xs),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
          child: LinearProgressIndicator(
            value: _strength,
            backgroundColor: AppColors.surfaceSecondaryLight,
            color: _color,
            minHeight: 4,
          ),
        ),
        const SizedBox(height: AppSpacing.xxs),
        Align(
          alignment: Alignment.centerRight,
          child: Text(
            _label,
            style: AppTypography.caption.copyWith(
              fontWeight: FontWeight.w600,
              color: _color,
            ),
          ),
        ),
      ],
    );
  }
}
