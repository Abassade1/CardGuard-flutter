import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../features/dashboard/providers/dashboard_provider.dart';
import '../../../shared/widgets/cg_snackbar.dart';
import '../widgets/settings_tile.dart';
import '../widgets/toggle_tile.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  void _showDaysBottomSheet(BuildContext context, WidgetRef ref) {
    final current = ref.read(notificationSettingsProvider).alertDaysBefore;

    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xl, 0, AppSpacing.xl, AppSpacing.xxl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: AppSpacing.md),
            Text('Alert timing', style: AppTypography.h3),
            const SizedBox(height: AppSpacing.md),
            for (final days in [1, 3, 7])
              ListTile(
                title: Text(
                  '$days day${days > 1 ? 's' : ''} before',
                  style: AppTypography.bodyMedium,
                ),
                trailing: days == current
                    ? const Icon(Icons.check_circle_rounded,
                        color: AppColors.primary)
                    : null,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                ),
                onTap: () {
                  ref
                      .read(notificationSettingsProvider.notifier)
                      .setAlertDaysBefore(days);
                  Navigator.pop(ctx);
                },
              ),
            const SizedBox(height: AppSpacing.md),
          ],
        ),
      ),
    );
  }

  void _showDeleteDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        ),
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
              style: TextStyle(color: AppColors.error),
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
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(top: AppSpacing.md),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Text('Settings', style: AppTypography.h2),
            ),
            const SizedBox(height: AppSpacing.lg),
            _SectionLabel('Account'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.primary.withOpacity(isDark ? 0.15 : 0.08),
                      AppColors.primaryLight.withOpacity(isDark ? 0.08 : 0.04),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  border: Border.all(
                    color: AppColors.primary.withOpacity(0.15),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppColors.primary, AppColors.primaryLight],
                        ),
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusSm),
                      ),
                      child: const Icon(
                        Icons.workspace_premium_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'CardGuard Plus',
                          style: AppTypography.bodyMedium.copyWith(
                            fontWeight: FontWeight.w700,
                            color: isDark
                                ? AppColors.textPrimaryDark
                                : AppColors.textPrimaryLight,
                          ),
                        ),
                        Text(
                          'Renews Jul 1, 2027',
                          style: AppTypography.caption.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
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
            const SizedBox(height: AppSpacing.xl),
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
            const SizedBox(height: AppSpacing.xl),
            _SectionLabel('Data'),
            SettingsTile(
              title: 'Export data as CSV',
              leadingIcon: Icons.download_rounded,
              onTap: () => CgSnackbar.show(
                context,
                message: 'CSV export would trigger share sheet.',
              ),
            ),
            SettingsTile(
              title: 'Connected banks',
              leadingIcon: Icons.account_balance_rounded,
              onTap: () => CgSnackbar.show(
                context,
                message: 'Bank connection list would open here.',
              ),
            ),
            SettingsTile(
              title: 'Data deletion request',
              leadingIcon: Icons.delete_outline_rounded,
              onTap: () => CgSnackbar.show(
                context,
                message: 'Would open mailto:support@cardguard.ca',
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            _SectionLabel('Danger zone'),
            SettingsTile(
              title: 'Delete account',
              titleColor: AppColors.error,
              leadingIcon: Icons.warning_rounded,
              onTap: () => _showDeleteDialog(context),
              trailing: const SizedBox.shrink(),
            ),
            const SizedBox(height: AppSpacing.xxl),
          ],
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.xs,
        AppSpacing.lg,
        AppSpacing.xs,
      ),
      child: Text(
        text.toUpperCase(),
        style: AppTypography.label.copyWith(
          color: isDark
              ? AppColors.textTertiaryDark
              : AppColors.textTertiaryLight,
        ),
      ),
    );
  }
}
