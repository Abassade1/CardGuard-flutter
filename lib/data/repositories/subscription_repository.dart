import '../mock/mock_subscriptions.dart';
import '../models/subscription.dart';

class SubscriptionRepository {
  List<Subscription> _subscriptions = List.of(mockSubscriptions);

  Future<List<Subscription>> getAll() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return _subscriptions;
  }

  Future<Subscription?> getById(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    try {
      return _subscriptions.firstWhere((s) => s.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<List<Subscription>> getUpcomingThisWeek() async {
    final all = await getAll();
    final now = DateTime.now();
    final weekFromNow = now.add(const Duration(days: 7));
    return all
        .where(
          (s) =>
              s.status == SubscriptionStatus.active &&
              s.nextChargeDate.isAfter(now) &&
              s.nextChargeDate.isBefore(weekFromNow),
        )
        .toList()
      ..sort((a, b) => a.nextChargeDate.compareTo(b.nextChargeDate));
  }

  Future<List<Subscription>> getGhostSubs() async {
    final all = await getAll();
    return all.where((s) => s.isGhostSub).toList();
  }

  Future<List<Subscription>> getByCard(String last4) async {
    final all = await getAll();
    return all.where((s) => s.cardLast4 == last4).toList();
  }

  Future<void> updateStatus(String id, SubscriptionStatus status) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    _subscriptions = _subscriptions.map((s) {
      if (s.id == id) return s.copyWith(status: status);
      return s;
    }).toList();
  }

  Future<double> getTotalMonthlySpend() async {
    final all = await getAll();
    return all
        .where((s) => s.status == SubscriptionStatus.active)
        .fold<double>(0, (sum, s) => sum + s.amountCad);
  }
}
