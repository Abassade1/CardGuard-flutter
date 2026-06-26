import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/alerts/screens/alerts_screen.dart';
import '../../features/cards/screens/cards_screen.dart';
import '../../features/dashboard/providers/dashboard_provider.dart';
import '../../features/dashboard/screens/dashboard_screen.dart';
import '../../features/onboarding/screens/bank_connect_screen.dart';
import '../../features/onboarding/screens/scan_complete_screen.dart';
import '../../features/onboarding/screens/welcome_screen.dart';
import '../../features/settings/screens/settings_screen.dart';
import '../../features/subscription_detail/screens/subscription_detail_screen.dart';
import '../../shared/widgets/cg_bottom_nav.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

final routerProvider = Provider<GoRouter>((ref) {
  final onboardingComplete = ref.watch(onboardingCompleteProvider);

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: onboardingComplete ? '/dashboard' : '/onboarding',
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const WelcomeScreen(),
        routes: [
          GoRoute(
            path: 'connect',
            builder: (context, state) => const BankConnectScreen(),
          ),
          GoRoute(
            path: 'complete',
            builder: (context, state) => const ScanCompleteScreen(),
          ),
        ],
      ),
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) =>
            _ShellScaffold(state: state, child: child),
        routes: [
          GoRoute(
            path: '/dashboard',
            builder: (context, state) => const DashboardScreen(),
            routes: [
              GoRoute(
                path: 'subscription/:id',
                parentNavigatorKey: _rootNavigatorKey,
                builder: (context, state) => SubscriptionDetailScreen(
                  subscriptionId: state.pathParameters['id']!,
                ),
              ),
            ],
          ),
          GoRoute(
            path: '/alerts',
            builder: (context, state) => const AlertsScreen(),
          ),
          GoRoute(
            path: '/cards',
            builder: (context, state) => const CardsScreen(),
          ),
          GoRoute(
            path: '/settings',
            builder: (context, state) => const SettingsScreen(),
          ),
        ],
      ),
    ],
  );
});

class _ShellScaffold extends ConsumerWidget {
  const _ShellScaffold({required this.state, required this.child});

  final GoRouterState state;
  final Widget child;

  int _currentIndex(String location) {
    if (location.startsWith('/alerts')) return 1;
    if (location.startsWith('/cards')) return 2;
    if (location.startsWith('/settings')) return 3;
    return 0;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final location = state.uri.toString();
    final unreadCount = ref.watch(unreadAlertCountProvider);

    return Scaffold(
      body: child,
      bottomNavigationBar: CgBottomNav(
        currentIndex: _currentIndex(location),
        alertBadgeCount: unreadCount.valueOrNull ?? 0,
        onTap: (index) {
          switch (index) {
            case 0:
              context.go('/dashboard');
            case 1:
              context.go('/alerts');
            case 2:
              context.go('/cards');
            case 3:
              context.go('/settings');
          }
        },
      ),
    );
  }
}
