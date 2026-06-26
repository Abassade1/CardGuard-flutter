import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';

class ActionButtonRow extends StatelessWidget {
  const ActionButtonRow({
    required this.onCancel,
    required this.onReminder,
    required this.onPause,
    super.key,
  });

  final VoidCallback onCancel;
  final VoidCallback onReminder;
  final VoidCallback onPause;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _ActionTile(
            label: 'Cancel',
            bgGradient: LinearGradient(
              colors: [
                AppColors.error.withOpacity(0.1),
                AppColors.errorLight.withOpacity(0.05),
              ],
            ),
            foregroundColor: AppColors.error,
            icon: Icons.cancel_rounded,
            onTap: onCancel,
          ),
        ),
        const SizedBox(width: AppSpacing.xs),
        Expanded(
          child: _ActionTile(
            label: 'Remind',
            bgGradient: LinearGradient(
              colors: [
                AppColors.info.withOpacity(0.1),
                AppColors.infoLight.withOpacity(0.05),
              ],
            ),
            foregroundColor: AppColors.info,
            icon: Icons.alarm_rounded,
            onTap: onReminder,
          ),
        ),
        const SizedBox(width: AppSpacing.xs),
        Expanded(
          child: _ActionTile(
            label: 'Pause',
            bgGradient: LinearGradient(
              colors: [
                AppColors.textTertiaryLight.withOpacity(0.1),
                AppColors.textTertiaryLight.withOpacity(0.05),
              ],
            ),
            foregroundColor: AppColors.textSecondaryLight,
            icon: Icons.pause_circle_rounded,
            onTap: onPause,
          ),
        ),
      ],
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.label,
    required this.bgGradient,
    required this.foregroundColor,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final Gradient bgGradient;
  final Color foregroundColor;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
          decoration: BoxDecoration(
            gradient: bgGradient,
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
          child: Column(
            children: [
              Icon(icon, color: foregroundColor, size: 22),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                label,
                style: AppTypography.caption.copyWith(
                  fontWeight: FontWeight.w700,
                  color: foregroundColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
