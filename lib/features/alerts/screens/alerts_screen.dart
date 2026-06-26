import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../data/models/alert.dart';
import '../../../features/dashboard/providers/dashboard_provider.dart';
import '../../../shared/widgets/cg_app_bar.dart';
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
      appBar: CgAppBar(
        title: 'Alerts',
        actions: [
          TextButton(
            onPressed: () {
              ref.read(alertRepositoryProvider).markAllAsRead();
              ref.invalidate(alertsProvider);
              ref.invalidate(unreadAlertCountProvider);
            },
            child: Text(
              'Mark all read',
              style: TextStyle(
                color: AppColors.teal600,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 44,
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
          const Divider(height: 1),
          Expanded(
            child: alertsAsync.when(
              loading: () => const CgLoadingShimmer(),
              error: (_, __) => const CgEmptyState(
                icon: Icons.error_outline,
                title: 'Could not load alerts',
                subtitle: 'Pull down to try again.',
              ),
              data: (alerts) {
                final filtered = filter == null
                    ? alerts
                    : alerts.where((a) => a.type == filter).toList();

                if (filtered.isEmpty) {
                  return const CgEmptyState(
                    icon: Icons.notifications_off_outlined,
                    title: 'No alerts — you\'re all caught up',
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.only(top: AppSpacing.sm),
                  itemCount: filtered.length,
                  separatorBuilder: (_, __) =>
                      const Divider(height: 1, indent: 40),
                  itemBuilder: (context, index) {
                    final alert = filtered[index];
                    return AlertListTile(
                      alert: alert,
                      onTap: () {
                        ref.read(alertRepositoryProvider).markAsRead(alert.id);
                        ref.invalidate(alertsProvider);
                        ref.invalidate(unreadAlertCountProvider);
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
    return Padding(
      padding: const EdgeInsets.only(right: AppSpacing.sm),
      child: GestureDetector(
        onTap: onTap,
        child: Chip(
          label: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: isSelected ? AppColors.white : AppColors.gray600,
            ),
          ),
          backgroundColor:
              isSelected ? AppColors.teal600 : AppColors.gray50,
          side: BorderSide(
            color: isSelected ? AppColors.teal600 : AppColors.gray100,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
        ),
      ),
    );
  }
}
