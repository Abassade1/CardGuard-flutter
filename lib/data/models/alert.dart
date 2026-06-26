import 'package:flutter/foundation.dart';

enum AlertType {
  renewalUpcoming,
  priceIncrease,
  ghostSub,
  duplicate,
  newDetected,
}

@immutable
class Alert {
  const Alert({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    required this.createdAt,
    required this.isRead,
    this.subscriptionId,
  });

  final String id;
  final AlertType type;
  final String title;
  final String body;
  final DateTime createdAt;
  final bool isRead;
  final String? subscriptionId;

  Alert copyWith({
    String? id,
    AlertType? type,
    String? title,
    String? body,
    DateTime? createdAt,
    bool? isRead,
    String? subscriptionId,
  }) {
    return Alert(
      id: id ?? this.id,
      type: type ?? this.type,
      title: title ?? this.title,
      body: body ?? this.body,
      createdAt: createdAt ?? this.createdAt,
      isRead: isRead ?? this.isRead,
      subscriptionId: subscriptionId ?? this.subscriptionId,
    );
  }
}
