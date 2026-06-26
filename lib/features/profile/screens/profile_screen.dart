import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../features/auth/providers/auth_provider.dart';
import '../../../features/dashboard/providers/dashboard_provider.dart';
import '../../../shared/widgets/cg_card.dart';
import '../../../shared/widgets/cg_snackbar.dart';
import '../../settings/widgets/settings_tile.dart';
import '../../settings/widgets/toggle_tile.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  void _showEditNameSheet(BuildContext context, WidgetRef ref) {
    final nameCtrl = TextEditingController(
      text: ref.read(authProvider).displayName ?? '',
    );
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.xl,
          0,
          AppSpacing.xl,
          MediaQuery.of(ctx).viewInsets.bottom + AppSpacing.xxl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: AppSpacing.md),
            Text('Edit Name', style: AppTypography.h3),
            const SizedBox(height: AppSpacing.lg),
            TextField(
              controller: nameCtrl,
              autofocus: true,
              decoration: InputDecoration(
                labelText: 'Display Name',
                filled: true,
                fillColor: isDark
                    ? AppColors.surfaceSecondaryDark
                    : AppColors.surfaceSecondaryLight,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(ctx);
                  CgSnackbar.show(
                    context,
                    message: 'Name updated successfully.',
                    type: SnackbarType.success,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  ),
                ),
                child: const Text('Save'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showChangePasswordSheet(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.xl,
          0,
          AppSpacing.xl,
          MediaQuery.of(ctx).viewInsets.bottom + AppSpacing.xxl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: AppSpacing.md),
            Text('Change Password', style: AppTypography.h3),
            const SizedBox(height: AppSpacing.lg),
            TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Current Password',
                filled: true,
                fillColor: isDark
                    ? AppColors.surfaceSecondaryDark
                    : AppColors.surfaceSecondaryLight,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'New Password',
                filled: true,
                fillColor: isDark
                    ? AppColors.surfaceSecondaryDark
                    : AppColors.surfaceSecondaryLight,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Confirm New Password',
                filled: true,
                fillColor: isDark
                    ? AppColors.surfaceSecondaryDark
                    : AppColors.surfaceSecondaryLight,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(ctx);
                  CgSnackbar.show(
                    context,
                    message: 'Password updated.',
                    type: SnackbarType.success,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  ),
                ),
                child: const Text('Update Password'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDaysSheet(BuildContext context, WidgetRef ref) {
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
                title: Text('$days day${days > 1 ? 's' : ''} before'),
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
          ],
        ),
      ),
    );
  }

  void _confirmLogout(BuildContext context, WidgetRef ref) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        ),
        title: const Text('Log out?'),
        content: const Text('You can log back in anytime.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              ref.read(authProvider.notifier).logout();
              ref.read(onboardingCompleteProvider.notifier).state = false;
              context.go('/welcome');
            },
            child: const Text('Log Out',
                style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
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
              CgSnackbar.show(context,
                  message: 'Account deletion requested.',
                  type: SnackbarType.error);
            },
            child: const Text('Delete',
                style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);
    final notifSettings = ref.watch(notificationSettingsProvider);
    final biometric = ref.watch(biometricEnabledProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final name = auth.displayName ?? 'CardGuard User';
    final email = auth.email ?? 'user@cardguard.ca';
    final initials = name.split(' ').map((w) => w.isEmpty ? '' : w[0]).take(2).join().toUpperCase();

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(top: AppSpacing.md),
          children: [
            // ── Header ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.primary, AppColors.primaryLight],
                      ),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.25),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        initials,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          style: AppTypography.h3.copyWith(
                            color: isDark
                                ? AppColors.textPrimaryDark
                                : AppColors.textPrimaryLight,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          email,
                          style: AppTypography.bodySmall.copyWith(
                            color: isDark
                                ? AppColors.textTertiaryDark
                                : AppColors.textTertiaryLight,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => _showEditNameSheet(context, ref),
                    icon: Icon(
                      Icons.edit_rounded,
                      size: 20,
                      color: isDark
                          ? AppColors.textTertiaryDark
                          : AppColors.textTertiaryLight,
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 300.ms),

            const SizedBox(height: AppSpacing.lg),

            // ── Plan Card ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: CgCard(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.primary.withOpacity(isDark ? 0.15 : 0.08),
                    AppColors.accent.withOpacity(isDark ? 0.08 : 0.04),
                  ],
                ),
                borderColor: AppColors.primary.withOpacity(0.15),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppColors.primary, AppColors.primaryLight],
                        ),
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusSm),
                      ),
                      child: const Icon(Icons.workspace_premium_rounded,
                          color: Colors.white, size: 22),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'CardGuard Plus',
                            style: AppTypography.h4.copyWith(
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
                    ),
                    TextButton(
                      onPressed: () => CgSnackbar.show(context,
                          message: 'Manage subscription page would open.'),
                      child: Text(
                        'Manage',
                        style: AppTypography.bodySmall.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ).animate().fadeIn(delay: 100.ms, duration: 300.ms),

            const SizedBox(height: AppSpacing.xl),

            // ── Account ──
            _SectionLabel('Account'),
            SettingsTile(
              title: 'Edit Name',
              leadingIcon: Icons.person_outline_rounded,
              subtitle: name,
              onTap: () => _showEditNameSheet(context, ref),
            ),
            SettingsTile(
              title: 'Email Address',
              leadingIcon: Icons.mail_outline_rounded,
              subtitle: email,
              onTap: () => CgSnackbar.show(context,
                  message: 'Email change requires verification.'),
            ),
            SettingsTile(
              title: 'Change Password',
              leadingIcon: Icons.lock_outline_rounded,
              onTap: () => _showChangePasswordSheet(context),
            ),

            const SizedBox(height: AppSpacing.xl),

            // ── Notifications ──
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
              onTap: () => _showDaysSheet(context, ref),
            ),

            const SizedBox(height: AppSpacing.xl),

            // ── Security ──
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

            // ── Data ──
            _SectionLabel('Data & Privacy'),
            SettingsTile(
              title: 'Export data as CSV',
              leadingIcon: Icons.download_rounded,
              onTap: () => CgSnackbar.show(context,
                  message: 'CSV export would trigger share sheet.'),
            ),
            SettingsTile(
              title: 'Connected banks',
              leadingIcon: Icons.account_balance_rounded,
              onTap: () => CgSnackbar.show(context,
                  message: 'Bank connection list would open.'),
            ),
            SettingsTile(
              title: 'Data deletion request',
              leadingIcon: Icons.delete_outline_rounded,
              onTap: () => CgSnackbar.show(context,
                  message: 'Would open mailto:support@cardguard.ca'),
            ),

            const SizedBox(height: AppSpacing.xl),

            // ── Actions ──
            _SectionLabel(''),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: OutlinedButton.icon(
                onPressed: () => _confirmLogout(context, ref),
                icon: const Icon(Icons.logout_rounded, size: 18),
                label: const Text('Log Out'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: isDark
                      ? AppColors.textSecondaryDark
                      : AppColors.textSecondaryLight,
                  side: BorderSide(
                    color: isDark ? AppColors.borderDark : AppColors.borderLight,
                  ),
                  minimumSize: const Size(double.infinity, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            SettingsTile(
              title: 'Delete account',
              titleColor: AppColors.error,
              leadingIcon: Icons.warning_rounded,
              onTap: () => _confirmDelete(context),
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
    if (text.isEmpty) return const SizedBox.shrink();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg, AppSpacing.xs, AppSpacing.lg, AppSpacing.xs,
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
