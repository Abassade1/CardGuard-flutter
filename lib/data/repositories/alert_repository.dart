import '../mock/mock_alerts.dart';
import '../models/alert.dart';

class AlertRepository {
  List<Alert> _alerts = List.of(mockAlerts);

  Future<List<Alert>> getAll() async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return _alerts;
  }

  Future<int> getUnreadCount() async {
    final all = await getAll();
    return all.where((a) => !a.isRead).length;
  }

  Future<void> markAsRead(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    _alerts = _alerts.map((a) {
      if (a.id == id) return a.copyWith(isRead: true);
      return a;
    }).toList();
  }

  Future<void> markAllAsRead() async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    _alerts = _alerts.map((a) => a.copyWith(isRead: true)).toList();
  }

  Future<List<Alert>> getByType(AlertType type) async {
    final all = await getAll();
    return all.where((a) => a.type == type).toList();
  }
}
