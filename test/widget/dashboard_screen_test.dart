import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:cardguard/app.dart';
import 'package:cardguard/features/auth/providers/auth_provider.dart';
import 'package:cardguard/features/dashboard/providers/dashboard_provider.dart';

void main() {
  group('DashboardScreen', () {
    testWidgets('shows dashboard when onboarding complete', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            onboardingCompleteProvider.overrideWith((ref) => true),
            onboardingSeenProvider.overrideWith((ref) => true),
          ],
          child: const CardGuardApp(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('CardGuard'), findsOneWidget);
      expect(find.text('MONTHLY SPEND'), findsOneWidget);
    });

    testWidgets('shows onboarding carousel when first launch', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(child: CardGuardApp()),
      );
      await tester.pumpAndSettle();

      expect(find.text('See every subscription'), findsOneWidget);
      expect(find.text('Continue'), findsOneWidget);
    });

    testWidgets('shows welcome auth after onboarding seen', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            onboardingSeenProvider.overrideWith((ref) => true),
          ],
          child: const CardGuardApp(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Create Account'), findsOneWidget);
      expect(find.text('Log In'), findsOneWidget);
    });
  });
}
