import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/cg_loading_shimmer.dart';
import '../providers/dashboard_provider.dart';
import '../widgets/ghost_sub_banner.dart';
import '../widgets/monthly_chart_widget.dart';
import '../widgets/spend_hero_card.dart';
import '../widgets/subscription_list_tile.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(dashboardStatsProvider);
    final upcomingAsync = ref.watch(upcomingSubscriptionsProvider);
    final subsAsync = ref.watch(subscriptionsProvider);
    final ghostAsync = ref.watch(ghostSubscriptionsProvider);
    final alertsAsync = ref.watch(alertsProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'CardGuard',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: isDark ? AppColors.white : AppColors.gray900,
          ),
        ),
        centerTitle: false,
      ),
      body: RefreshIndicator(
        color: AppColors.teal600,
        onRefresh: () async {
          ref.invalidate(subscriptionsProvider);
          ref.invalidate(alertsProvider);
          ref.invalidate(dashboardStatsProvider);
        },
        child: statsAsync.when(
          loading: () => const CgLoadingShimmer(),
          error: (error, _) => _ErrorView(
            onRetry: () => ref.invalidate(dashboardStatsProvider),
          ),
          data: (stats) => ListView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            children: [
              SpendHeroCard(stats: stats),
              const SizedBox(height: AppSpacing.lg),
              ghostAsync.when(
                loading: () => const SizedBox.shrink(),
                error: (_, __) => const SizedBox.shrink(),
                data: (ghosts) => ghosts.isEmpty
                    ? const SizedBox.shrink()
                    : Padding(
                        padding: const EdgeInsets.only(
                          bottom: AppSpacing.lg,
                        ),
                        child: GhostSubBanner(
                          count: ghosts.length,
                          onTap: () {},
                        ),
                      ),
              ),
              _SectionHeader(title: 'Upcoming this week'),
              const SizedBox(height: AppSpacing.sm),
              upcomingAsync.when(
                loading: () => const CgLoadingShimmer(itemCount: 3),
                error: (_, __) => const _InlineError(),
                data: (upcoming) {
                  if (upcoming.isEmpty) {
                    return Padding(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      child: Text(
                        'No upcoming charges this week.',
                        style: TextStyle(
                          color: isDark
                              ? AppColors.gray400
                              : AppColors.gray600,
                        ),
                      ),
                    );
                  }
                  final unreadSubIds = alertsAsync.valueOrNull
                          ?.where((a) => !a.isRead)
                          .map((a) => a.subscriptionId)
                          .toSet() ??
                      {};
                  return Column(
                    children: upcoming
                        .map(
                          (sub) => SubscriptionListTile(
                            subscription: sub,
                            hasUnreadAlert:
                                unreadSubIds.contains(sub.id),
                            onTap: () => context.go(
                              '/dashboard/subscription/${sub.id}',
                            ),
                          ),
                        )
                        .toList(),
                  );
                },
              ),
              const SizedBox(height: AppSpacing.xxl),
              const MonthlyChartWidget(),
              const SizedBox(height: AppSpacing.xxl),
              _SectionHeader(title: 'All subscriptions'),
              const SizedBox(height: AppSpacing.sm),
              subsAsync.when(
                loading: () => const CgLoadingShimmer(),
                error: (_, __) => const _InlineError(),
                data: (subs) {
                  final sorted = List.of(subs)
                    ..sort(
                      (a, b) => b.amountCad.compareTo(a.amountCad),
                    );
                  final unreadSubIds = alertsAsync.valueOrNull
                          ?.where((a) => !a.isRead)
                          .map((a) => a.subscriptionId)
                          .toSet() ??
                      {};
                  return Column(
                    children: sorted
                        .map(
                          (sub) => SubscriptionListTile(
                            subscription: sub,
                            hasUnreadAlert:
                                unreadSubIds.contains(sub.id),
                            onTap: () => context.go(
                              '/dashboard/subscription/${sub.id}',
                            ),
                          ),
                        )
                        .toList(),
                  );
                },
              ),
              const SizedBox(height: AppSpacing.xxxl),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Text(
      title,
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: isDark ? AppColors.white : AppColors.gray900,
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.onRetry});
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off, size: 48, color: AppColors.gray400),
            const SizedBox(height: AppSpacing.lg),
            const Text(
              "Couldn't load your subscriptions.\nCheck your connection.",
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.gray600),
            ),
            const SizedBox(height: AppSpacing.lg),
            TextButton(
              onPressed: onRetry,
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}

class _InlineError extends StatelessWidget {
  const _InlineError();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.coral50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Row(
        children: [
          Icon(Icons.error_outline, color: AppColors.coral600, size: 18),
          SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              'Something went wrong loading this section.',
              style: TextStyle(color: AppColors.coral600, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}
