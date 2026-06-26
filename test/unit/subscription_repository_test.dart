import 'package:flutter_test/flutter_test.dart';

import 'package:cardguard/data/models/subscription.dart';
import 'package:cardguard/data/repositories/subscription_repository.dart';

void main() {
  late SubscriptionRepository repo;

  setUp(() {
    repo = SubscriptionRepository();
  });

  group('SubscriptionRepository', () {
    test('getAll returns 12 mock subscriptions', () async {
      final subs = await repo.getAll();
      expect(subs.length, 12);
    });

    test('getById returns correct subscription', () async {
      final sub = await repo.getById('sub_001');
      expect(sub, isNotNull);
      expect(sub!.name, 'Netflix');
    });

    test('getById returns null for unknown id', () async {
      final sub = await repo.getById('nonexistent');
      expect(sub, isNull);
    });

    test('getGhostSubs returns only ghost subscriptions', () async {
      final ghosts = await repo.getGhostSubs();
      expect(ghosts.length, 2);
      for (final s in ghosts) {
        expect(s.isGhostSub, isTrue);
      }
    });

    test('getUpcomingThisWeek returns subs within 7 days', () async {
      final upcoming = await repo.getUpcomingThisWeek();
      final now = DateTime.now();
      final weekFromNow = now.add(const Duration(days: 7));
      for (final s in upcoming) {
        expect(s.nextChargeDate.isAfter(now), isTrue);
        expect(s.nextChargeDate.isBefore(weekFromNow), isTrue);
      }
    });

    test('getByCard filters by card last4', () async {
      final visa = await repo.getByCard('4821');
      final mc = await repo.getByCard('3310');

      for (final s in visa) {
        expect(s.cardLast4, '4821');
      }
      for (final s in mc) {
        expect(s.cardLast4, '3310');
      }
      expect(visa.length + mc.length, 12);
    });

    test('getTotalMonthlySpend sums active subscriptions', () async {
      final total = await repo.getTotalMonthlySpend();
      expect(total, greaterThan(0));
    });

    test('updateStatus changes subscription status', () async {
      await repo.updateStatus('sub_001', SubscriptionStatus.paused);
      final sub = await repo.getById('sub_001');
      expect(sub!.status, SubscriptionStatus.paused);
    });
  });
}
