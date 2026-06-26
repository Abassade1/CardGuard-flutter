import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../data/models/alert.dart';
import '../../../features/dashboard/providers/dashboard_provider.dart';
import '../../../core/services/error_handler.dart';
import '../../../shared/widgets/cg_empty_state.dart';
import '../../../shared/widgets/cg_loading_shimmer.dart';
import '../widgets/alert_list_tile.dart';

final _alertFilterProvider = StateProvider<AlertType?>((ref) => null);

class AlertsScreen extends ConsumerWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final alertsAsync = ref.watch(alertsProvider);
    final filter = ref.watch(_alertFilterProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.lg,
                0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Alerts', style: AppTypography.h2),
                  TextButton(
                    onPressed: () {
                      ref.read(alertRepositoryProvider).markAllAsRead();
                      ref
                        ..invalidate(alertsProvider)
                        ..invalidate(unreadAlertCountProvider);
                    },
                    child: Text(
                      'Mark all read',
                      style: AppTypography.bodySmall.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            SizedBox(
              height: 38,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                ),
                children: [
                  _FilterChip(
                    label: 'All',
                    isSelected: filter == null,
                    onTap: () => ref
                        .read(_alertFilterProvider.notifier)
                        .state = null,
                  ),
                  _FilterChip(
                    label: 'Price changes',
                    isSelected: filter == AlertType.priceIncrease,
                    onTap: () => ref
                        .read(_alertFilterProvider.notifier)
                        .state = AlertType.priceIncrease,
                  ),
                  _FilterChip(
                    label: 'Renewals',
                    isSelected: filter == AlertType.renewalUpcoming,
                    onTap: () => ref
                        .read(_alertFilterProvider.notifier)
                        .state = AlertType.renewalUpcoming,
                  ),
                  _FilterChip(
                    label: 'Ghost subs',
                    isSelected: filter == AlertType.ghostSub,
                    onTap: () => ref
                        .read(_alertFilterProvider.notifier)
                        .state = AlertType.ghostSub,
                  ),
                  _FilterChip(
                    label: 'New detected',
                    isSelected: filter == AlertType.newDetected,
                    onTap: () => ref
                        .read(_alertFilterProvider.notifier)
                        .state = AlertType.newDetected,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Expanded(
              child: alertsAsync.when(
                loading: () => const CgLoadingShimmer(),
                error: (e, __) => ErrorCard(
                  message: ErrorHandler.userMessage(e),
                  onRetry: () => ref.invalidate(alertsProvider),
                ),
                data: (alerts) {
                  final filtered = filter == null
                      ? alerts
                      : alerts.where((a) => a.type == filter).toList();

                  if (filtered.isEmpty) {
                    return const CgEmptyState(
                      icon: Icons.notifications_off_rounded,
                      title: "No alerts — you're all caught up",
                    );
                  }

                  return ListView.separated(
                    padding: const EdgeInsets.only(top: AppSpacing.xs),
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) =>
                        const Divider(height: 1, indent: 64),
                    itemBuilder: (context, index) {
                      final alert = filtered[index];
                      return AlertListTile(
                        alert: alert,
                        onTap: () {
                          ref
                              .read(alertRepositoryProvider)
                              .markAsRead(alert.id);
                          ref
                            ..invalidate(alertsProvider)
                            ..invalidate(unreadAlertCountProvider);
                          if (alert.subscriptionId != null) {
                            context.go(
                              '/dashboard/subscription/${alert.subscriptionId}',
                            );
                          }
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(right: AppSpacing.xs),
      child: Semantics(
        button: true,
        label: 'Filter: $label${isSelected ? ", selected" : ""}',
        child: GestureDetector(
          onTap: onTap,
          child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.xs,
          ),
          decoration: BoxDecoration(
            gradient: isSelected
                ? const LinearGradient(
                    colors: [AppColors.primary, AppColors.primaryLight],
                  )
                : null,
            color: isSelected
                ? null
                : (isDark
                    ? AppColors.surfaceSecondaryDark
                    : AppColors.surfaceSecondaryLight),
            borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.25),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Center(
            child: Text(
              label,
              style: AppTypography.caption.copyWith(
                fontWeight: FontWeight.w600,
                color: isSelected
                    ? Colors.white
                    : (isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight),
              ),
            ),
          ),
        ),
      ),
      ),
    );
  }
}
