import '../models/alert.dart';

final mockAlerts = <Alert>[
  Alert(
    id: 'alert_001',
    type: AlertType.priceIncrease,
    title: 'Adobe Creative Cloud price increase',
    body:
        'Your Adobe Creative Cloud subscription increased from \$79.99 to \$89.99/mo — that\'s +\$120/yr.',
    createdAt: DateTime.now().subtract(const Duration(hours: 2)),
    isRead: false,
    subscriptionId: 'sub_002',
  ),
  Alert(
    id: 'alert_002',
    type: AlertType.ghostSub,
    title: 'Duolingo+ may be unused',
    body:
        'You haven\'t used Duolingo+ in over 60 days but you\'re still being charged \$9.99/mo.',
    createdAt: DateTime.now().subtract(const Duration(hours: 5)),
    isRead: false,
    subscriptionId: 'sub_004',
  ),
  Alert(
    id: 'alert_003',
    type: AlertType.renewalUpcoming,
    title: 'Netflix renews in 3 days',
    body:
        'Your Netflix subscription (\$20.99/mo) will renew on ${_formatDate(DateTime.now().add(const Duration(days: 3)))}.',
    createdAt: DateTime.now().subtract(const Duration(hours: 8)),
    isRead: false,
    subscriptionId: 'sub_001',
  ),
  Alert(
    id: 'alert_004',
    type: AlertType.duplicate,
    title: 'Duplicate streaming services detected',
    body:
        'You\'re paying for both Netflix (\$20.99/mo) and Crave (\$19.99/mo). Consider whether you need both.',
    createdAt: DateTime.now().subtract(const Duration(days: 1)),
    isRead: true,
    subscriptionId: 'sub_005',
  ),
  Alert(
    id: 'alert_005',
    type: AlertType.newDetected,
    title: 'New subscription detected',
    body:
        'We detected a new recurring charge: LinkedIn Premium at \$59.99/mo on Visa ···4821.',
    createdAt: DateTime.now().subtract(const Duration(days: 2)),
    isRead: true,
    subscriptionId: 'sub_012',
  ),
  Alert(
    id: 'alert_006',
    type: AlertType.ghostSub,
    title: 'Headspace may be unused',
    body:
        'You haven\'t used Headspace in over 90 days but you\'re still being charged \$12.99/mo.',
    createdAt: DateTime.now().subtract(const Duration(days: 3)),
    isRead: true,
    subscriptionId: 'sub_010',
  ),
];

String _formatDate(DateTime date) =>
    '${date.month}/${date.day}/${date.year}';
