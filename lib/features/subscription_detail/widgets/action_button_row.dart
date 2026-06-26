import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';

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
            label: 'Cancel\nsubscription',
            backgroundColor: AppColors.coral50,
            foregroundColor: AppColors.coral600,
            icon: Icons.cancel_outlined,
            onTap: onCancel,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: _ActionTile(
            label: 'Set\nreminder',
            backgroundColor: AppColors.blue50,
            foregroundColor: AppColors.blue600,
            icon: Icons.alarm_outlined,
            onTap: onReminder,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: _ActionTile(
            label: 'Pause\ntracking',
            backgroundColor: AppColors.gray50,
            foregroundColor: AppColors.gray600,
            icon: Icons.pause_circle_outline,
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
    required this.backgroundColor,
    required this.foregroundColor,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final Color backgroundColor;
  final Color foregroundColor;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label.replaceAll('\n', ' '),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Icon(icon, color: foregroundColor, size: 24),
              const SizedBox(height: AppSpacing.sm),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: foregroundColor,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
