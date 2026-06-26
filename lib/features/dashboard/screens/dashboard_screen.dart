import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/services/error_handler.dart';
import '../../../shared/widgets/cg_card.dart';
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
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.primary,
          onRefresh: () async {
            ref
              ..invalidate(subscriptionsProvider)
              ..invalidate(alertsProvider)
              ..invalidate(dashboardStatsProvider);
          },
          child: statsAsync.when(
            loading: () => const CgLoadingShimmer(),
            error: (error, _) => _ErrorView(
              error: error,
              onRetry: () => ref.invalidate(dashboardStatsProvider),
            ),
            data: (stats) => ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg, AppSpacing.sm, AppSpacing.lg, AppSpacing.xxl,
              ),
              children: [
                // ── Header ──
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'CardGuard',
                          style: AppTypography.h2.copyWith(
                            color: isDark
                                ? AppColors.textPrimaryDark
                                : AppColors.textPrimaryLight,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Subscription overview',
                          style: AppTypography.caption.copyWith(
                            color: isDark
                                ? AppColors.textTertiaryDark
                                : AppColors.textTertiaryLight,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppColors.primary, AppColors.primaryLight],
                        ),
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusMd),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.25),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.shield_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ],
                ).animate().fadeIn(duration: 300.ms),

                const SizedBox(height: AppSpacing.lg),

                // ── Hero ──
                SpendHeroCard(stats: stats)
                    .animate()
                    .fadeIn(duration: 500.ms)
                    .slideY(begin: 0.04, end: 0),

                const SizedBox(height: AppSpacing.md),

                // ── Quick Actions ──
                Row(
                  children: [
                    _QuickAction(
                      icon: Icons.search_rounded,
                      label: 'Find',
                      color: AppColors.primary,
                      onTap: () {},
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    _QuickAction(
                      icon: Icons.bar_chart_rounded,
                      label: 'Insights',
                      color: AppColors.accent,
                      onTap: () {},
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    _QuickAction(
                      icon: Icons.visibility_off_rounded,
                      label: 'Ghost',
                      color: AppColors.warning,
                      onTap: () {},
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    _QuickAction(
                      icon: Icons.download_rounded,
                      label: 'Export',
                      color: AppColors.info,
                      onTap: () {},
                    ),
                  ],
                )
                    .animate()
                    .fadeIn(delay: 200.ms, duration: 400.ms)
                    .slideY(begin: 0.05, end: 0),

                const SizedBox(height: AppSpacing.md),

                // ── Ghost Banner ──
                ghostAsync.when(
                  loading: () => const SizedBox.shrink(),
                  error: (_, __) => const SizedBox.shrink(),
                  data: (ghosts) => ghosts.isEmpty
                      ? const SizedBox.shrink()
                      : Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.md),
                          child: GhostSubBanner(
                            count: ghosts.length,
                            onTap: () {},
                          ).animate().fadeIn(delay: 300.ms, duration: 400.ms),
                        ),
                ),

                // ── AI Insight ──
                _AiInsightCard()
                    .animate()
                    .fadeIn(delay: 350.ms, duration: 400.ms)
                    .slideY(begin: 0.04, end: 0),

                const SizedBox(height: AppSpacing.xl),

                // ── Upcoming ──
                _SectionHeader(
                  title: 'Upcoming this week',
                  icon: Icons.schedule_rounded,
                ),
                const SizedBox(height: AppSpacing.xs),
                upcomingAsync.when(
                  loading: () => const CgLoadingShimmer(itemCount: 3),
                  error: (e, __) => _InlineError(error: e),
                  data: (upcoming) {
                    if (upcoming.isEmpty) {
                      return Padding(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        child: Text(
                          'No upcoming charges this week.',
                          style: AppTypography.bodyMedium.copyWith(
                            color: isDark
                                ? AppColors.textTertiaryDark
                                : AppColors.textTertiaryLight,
                          ),
                        ),
                      );
                    }
                    final unreadSubIds = alertsAsync.valueOrNull
                            ?.where((a) => !a.isRead)
                            .map((a) => a.subscriptionId)
                            .toSet() ??
                        {};
                    return CgCard(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.xs,
                      ),
                      child: Column(
                        children: upcoming
                            .map(
                              (sub) => SubscriptionListTile(
                                subscription: sub,
                                hasUnreadAlert: unreadSubIds.contains(sub.id),
                                onTap: () => context.go(
                                  '/dashboard/subscription/${sub.id}',
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    );
                  },
                ),

                const SizedBox(height: AppSpacing.xl),

                // ── Chart ──
                const MonthlyChartWidget()
                    .animate()
                    .fadeIn(delay: 500.ms, duration: 400.ms),

                const SizedBox(height: AppSpacing.xl),

                // ── All Subs ──
                _SectionHeader(
                  title: 'All subscriptions',
                  icon: Icons.layers_rounded,
                ),
                const SizedBox(height: AppSpacing.xs),
                subsAsync.when(
                  loading: () => const CgLoadingShimmer(),
                  error: (e, __) => _InlineError(error: e),
                  data: (subs) {
                    final sorted = List.of(subs)
                      ..sort((a, b) => b.amountCad.compareTo(a.amountCad));
                    final unreadSubIds = alertsAsync.valueOrNull
                            ?.where((a) => !a.isRead)
                            .map((a) => a.subscriptionId)
                            .toSet() ??
                        {};
                    return CgCard(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.xs,
                      ),
                      child: Column(
                        children: sorted
                            .map(
                              (sub) => SubscriptionListTile(
                                subscription: sub,
                                hasUnreadAlert: unreadSubIds.contains(sub.id),
                                onTap: () => context.go(
                                  '/dashboard/subscription/${sub.id}',
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ── Quick Action Button ──
class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Expanded(
      child: Semantics(
        button: true,
        label: label,
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          decoration: BoxDecoration(
            color: isDark
                ? AppColors.surfaceElevatedDark
                : AppColors.surfaceLight,
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            border: Border.all(
              color: isDark ? AppColors.borderDark : AppColors.borderLight,
              width: 0.5,
            ),
          ),
          child: Column(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                ),
                child: Icon(icon, size: 18, color: color),
              ),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                label,
                style: AppTypography.caption.copyWith(
                  fontWeight: FontWeight.w600,
                  color: isDark
                      ? AppColors.textSecondaryDark
                      : AppColors.textSecondaryLight,
                ),
              ),
            ],
          ),
        ),
      ),
      ),
    );
  }
}

// ── AI Insight Card ──
class _AiInsightCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [
                  AppColors.accent.withOpacity(0.08),
                  AppColors.primary.withOpacity(0.05),
                ]
              : [
                  AppColors.accent.withOpacity(0.06),
                  AppColors.primary.withOpacity(0.03),
                ],
        ),
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.accent.withOpacity(0.12)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.accent, AppColors.primary],
              ),
              borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
            ),
            child: const Icon(Icons.auto_awesome_rounded,
                size: 18, color: Colors.white),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'AI Insight',
                  style: AppTypography.caption.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.accent,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'You could save \$22.98/mo by cancelling 2 unused subscriptions.',
                  style: AppTypography.bodySmall.copyWith(
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.arrow_forward_ios_rounded,
            size: 14,
            color: AppColors.accent.withOpacity(0.6),
          ),
        ],
      ),
    );
  }
}

// ── Section Header ──
class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.icon});
  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      children: [
        Icon(icon, size: 16,
            color: isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight),
        const SizedBox(width: AppSpacing.xs),
        Text(
          title,
          style: AppTypography.h4.copyWith(
            color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
          ),
        ),
      ],
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.onRetry, this.error});
  final VoidCallback onRetry;
  final Object? error;

  @override
  Widget build(BuildContext context) {
    return ErrorCard(
      message: error != null
          ? ErrorHandler.userMessage(error!)
          : "Couldn't load your subscriptions. Check your connection.",
      onRetry: onRetry,
    );
  }
}

class _InlineError extends StatelessWidget {
  const _InlineError({this.error, this.onRetry});
  final Object? error;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return InlineErrorBanner(
      message: error != null
          ? ErrorHandler.userMessage(error!)
          : 'Something went wrong loading this section.',
      onRetry: onRetry,
    );
  }
}
