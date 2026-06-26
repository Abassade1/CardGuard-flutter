import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/alert.dart';
import '../../../data/models/card_on_file.dart';
import '../../../data/models/subscription.dart';
import '../../../data/repositories/alert_repository.dart';
import '../../../data/repositories/card_repository.dart';
import '../../../data/repositories/subscription_repository.dart';

class DashboardStats {
  const DashboardStats({
    required this.totalMonthlyCad,
    required this.activeCount,
    required this.alertCount,
    required this.ghostSubCount,
  });

  final double totalMonthlyCad;
  final int activeCount;
  final int alertCount;
  final int ghostSubCount;
}

final subscriptionRepositoryProvider = Provider<SubscriptionRepository>(
  (ref) => SubscriptionRepository(),
);

final alertRepositoryProvider = Provider<AlertRepository>(
  (ref) => AlertRepository(),
);

final cardRepositoryProvider = Provider<CardRepository>(
  (ref) => CardRepository(),
);

final subscriptionsProvider =
    FutureProvider<List<Subscription>>((ref) async {
  final repo = ref.watch(subscriptionRepositoryProvider);
  return repo.getAll();
});

final upcomingSubscriptionsProvider =
    FutureProvider<List<Subscription>>((ref) async {
  final repo = ref.watch(subscriptionRepositoryProvider);
  return repo.getUpcomingThisWeek();
});

final ghostSubscriptionsProvider =
    FutureProvider<List<Subscription>>((ref) async {
  final repo = ref.watch(subscriptionRepositoryProvider);
  return repo.getGhostSubs();
});

final subscriptionByIdProvider =
    FutureProvider.family<Subscription?, String>((ref, id) async {
  final repo = ref.watch(subscriptionRepositoryProvider);
  return repo.getById(id);
});

final subscriptionsByCardProvider =
    FutureProvider.family<List<Subscription>, String>((ref, last4) async {
  final repo = ref.watch(subscriptionRepositoryProvider);
  return repo.getByCard(last4);
});

final alertsProvider = FutureProvider<List<Alert>>((ref) async {
  final repo = ref.watch(alertRepositoryProvider);
  return repo.getAll();
});

final unreadAlertCountProvider = FutureProvider<int>((ref) async {
  final repo = ref.watch(alertRepositoryProvider);
  return repo.getUnreadCount();
});

final cardsProvider = FutureProvider<List<CardOnFile>>((ref) async {
  final repo = ref.watch(cardRepositoryProvider);
  return repo.getAll();
});

final dashboardStatsProvider = FutureProvider<DashboardStats>((ref) async {
  final subs = await ref.watch(subscriptionsProvider.future);
  final alerts = await ref.watch(alertsProvider.future);

  final activeSubs =
      subs.where((s) => s.status == SubscriptionStatus.active).toList();
  final totalMonthly =
      activeSubs.fold<double>(0, (sum, s) => sum + s.amountCad);
  final ghostCount = subs.where((s) => s.isGhostSub).length;
  final unreadAlerts = alerts.where((a) => !a.isRead).length;

  return DashboardStats(
    totalMonthlyCad: totalMonthly,
    activeCount: activeSubs.length,
    alertCount: unreadAlerts,
    ghostSubCount: ghostCount,
  );
});

final notificationSettingsProvider =
    StateNotifierProvider<NotificationSettingsNotifier, NotificationSettings>(
  (ref) => NotificationSettingsNotifier(),
);

class NotificationSettings {
  const NotificationSettings({
    this.renewalAlerts = true,
    this.priceChangeAlerts = true,
    this.ghostSubAlerts = true,
    this.newSubAlerts = true,
    this.alertDaysBefore = 3,
  });

  final bool renewalAlerts;
  final bool priceChangeAlerts;
  final bool ghostSubAlerts;
  final bool newSubAlerts;
  final int alertDaysBefore;

  NotificationSettings copyWith({
    bool? renewalAlerts,
    bool? priceChangeAlerts,
    bool? ghostSubAlerts,
    bool? newSubAlerts,
    int? alertDaysBefore,
  }) {
    return NotificationSettings(
      renewalAlerts: renewalAlerts ?? this.renewalAlerts,
      priceChangeAlerts: priceChangeAlerts ?? this.priceChangeAlerts,
      ghostSubAlerts: ghostSubAlerts ?? this.ghostSubAlerts,
      newSubAlerts: newSubAlerts ?? this.newSubAlerts,
      alertDaysBefore: alertDaysBefore ?? this.alertDaysBefore,
    );
  }
}

class NotificationSettingsNotifier extends StateNotifier<NotificationSettings> {
  NotificationSettingsNotifier() : super(const NotificationSettings());

  void toggleRenewalAlerts() =>
      state = state.copyWith(renewalAlerts: !state.renewalAlerts);

  void togglePriceChangeAlerts() =>
      state = state.copyWith(priceChangeAlerts: !state.priceChangeAlerts);

  void toggleGhostSubAlerts() =>
      state = state.copyWith(ghostSubAlerts: !state.ghostSubAlerts);

  void toggleNewSubAlerts() =>
      state = state.copyWith(newSubAlerts: !state.newSubAlerts);

  void setAlertDaysBefore(int days) =>
      state = state.copyWith(alertDaysBefore: days);
}

final biometricEnabledProvider = StateProvider<bool>((ref) => false);

final onboardingCompleteProvider = StateProvider<bool>((ref) => false);
