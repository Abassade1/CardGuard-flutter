import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../features/dashboard/providers/dashboard_provider.dart';
import '../../../shared/widgets/cg_app_bar.dart';
import '../../../shared/widgets/cg_snackbar.dart';
import '../widgets/settings_tile.dart';
import '../widgets/toggle_tile.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  void _showDaysBottomSheet(BuildContext context, WidgetRef ref) {
    final current =
        ref.read(notificationSettingsProvider).alertDaysBefore;

    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.gray100,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: AppSpacing.xxl),
            Text('Alert timing', style: AppTypography.titleLarge),
            const SizedBox(height: AppSpacing.lg),
            for (final days in [1, 3, 7])
              ListTile(
                title: Text('$days day${days > 1 ? 's' : ''} before'),
                trailing: days == current
                    ? const Icon(Icons.check, color: AppColors.teal600)
                    : null,
                onTap: () {
                  ref
                      .read(notificationSettingsProvider.notifier)
                      .setAlertDaysBefore(days);
                  Navigator.pop(ctx);
                },
              ),
            const SizedBox(height: AppSpacing.lg),
          ],
        ),
      ),
    );
  }

  void _showDeleteDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete account?'),
        content: const Text(
          'This will permanently delete your account and all data. '
          'This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              CgSnackbar.show(
                context,
                message: 'Account deletion requested.',
                type: SnackbarType.error,
              );
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: AppColors.coral600),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifSettings = ref.watch(notificationSettingsProvider);
    final biometric = ref.watch(biometricEnabledProvider);
    return Scaffold(
      appBar: const CgAppBar(title: 'Settings'),
      body: ListView(
        children: [
          _SectionLabel('Account'),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: AppColors.teal50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.workspace_premium,
                  color: AppColors.teal600,
                ),
                const SizedBox(width: AppSpacing.md),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'CardGuard Plus',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: AppColors.teal900,
                      ),
                    ),
                    Text(
                      'Renews Jul 1, 2027',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.teal600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          _SectionLabel('Notifications'),
          ToggleTile(
            title: 'Renewal alerts',
            value: notifSettings.renewalAlerts,
            onChanged: (_) => ref
                .read(notificationSettingsProvider.notifier)
                .toggleRenewalAlerts(),
          ),
          ToggleTile(
            title: 'Price change alerts',
            value: notifSettings.priceChangeAlerts,
            onChanged: (_) => ref
                .read(notificationSettingsProvider.notifier)
                .togglePriceChangeAlerts(),
          ),
          ToggleTile(
            title: 'Ghost sub alerts',
            value: notifSettings.ghostSubAlerts,
            onChanged: (_) => ref
                .read(notificationSettingsProvider.notifier)
                .toggleGhostSubAlerts(),
          ),
          ToggleTile(
            title: 'New subscription detected',
            value: notifSettings.newSubAlerts,
            onChanged: (_) => ref
                .read(notificationSettingsProvider.notifier)
                .toggleNewSubAlerts(),
          ),
          SettingsTile(
            title: 'Alert timing',
            subtitle:
                '${notifSettings.alertDaysBefore} day${notifSettings.alertDaysBefore > 1 ? 's' : ''} before',
            onTap: () => _showDaysBottomSheet(context, ref),
          ),
          const SizedBox(height: AppSpacing.xxl),
          _SectionLabel('Security'),
          ToggleTile(
            title: 'Biometric lock',
            value: biometric,
            onChanged: (v) =>
                ref.read(biometricEnabledProvider.notifier).state = v,
          ),
          SettingsTile(
            title: 'Auto-lock after',
            subtitle: '1 minute',
            onTap: () {},
          ),
          const SizedBox(height: AppSpacing.xxl),
          _SectionLabel('Data'),
          SettingsTile(
            title: 'Export data as CSV',
            leadingIcon: Icons.download_outlined,
            onTap: () => CgSnackbar.show(
              context,
              message: 'CSV export would trigger share sheet.',
            ),
          ),
          SettingsTile(
            title: 'Connected banks',
            leadingIcon: Icons.account_balance_outlined,
            onTap: () => CgSnackbar.show(
              context,
              message: 'Bank connection list would open here.',
            ),
          ),
          SettingsTile(
            title: 'Data deletion request',
            leadingIcon: Icons.delete_outline,
            onTap: () => CgSnackbar.show(
              context,
              message: 'Would open mailto:support@cardguard.ca',
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          _SectionLabel('Danger zone'),
          SettingsTile(
            title: 'Delete account',
            titleColor: AppColors.coral600,
            leadingIcon: Icons.warning_outlined,
            onTap: () => _showDeleteDialog(context),
            trailing: const SizedBox.shrink(),
          ),
          const SizedBox(height: AppSpacing.xxxl),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.sm,
        AppSpacing.lg,
        AppSpacing.sm,
      ),
      child: Text(
        text.toUpperCase(),
        style: AppTypography.labelMedium,
      ),
    );
  }
}
