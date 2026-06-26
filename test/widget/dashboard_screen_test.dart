import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:cardguard/app.dart';
import 'package:cardguard/features/dashboard/providers/dashboard_provider.dart';

void main() {
  group('DashboardScreen', () {
    testWidgets('shows dashboard when onboarding complete', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            onboardingCompleteProvider.overrideWith((ref) => true),
          ],
          child: const CardGuardApp(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('CardGuard'), findsOneWidget);
      expect(find.text('MONTHLY SPEND'), findsOneWidget);
    });

    testWidgets('shows onboarding when not complete', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: CardGuardApp(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Connect my bank'), findsOneWidget);
      expect(find.text('Browse demo'), findsOneWidget);
    });

    testWidgets('browse demo navigates to dashboard', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: CardGuardApp(),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Browse demo'));
      await tester.pumpAndSettle();

      expect(find.text('MONTHLY SPEND'), findsOneWidget);
    });
  });
}
