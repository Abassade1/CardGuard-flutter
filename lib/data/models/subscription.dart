import 'package:flutter/foundation.dart';

enum SubscriptionStatus { active, paused, cancelled }

@immutable
class Subscription {
  const Subscription({
    required this.id,
    required this.name,
    required this.category,
    required this.amountCad,
    required this.billingCycle,
    required this.nextChargeDate,
    required this.cardLast4,
    required this.cardBrand,
    required this.status,
    required this.isGhostSub,
    required this.hasPriceChanged,
    this.previousAmountCad,
    this.firstChargedDate,
    this.cancelUrl,
    this.usageScore,
  });

  final String id;
  final String name;
  final String category;
  final double amountCad;
  final String billingCycle;
  final DateTime nextChargeDate;
  final String cardLast4;
  final String cardBrand;
  final SubscriptionStatus status;
  final bool isGhostSub;
  final bool hasPriceChanged;
  final double? previousAmountCad;
  final DateTime? firstChargedDate;
  final String? cancelUrl;
  final double? usageScore;

  Subscription copyWith({
    String? id,
    String? name,
    String? category,
    double? amountCad,
    String? billingCycle,
    DateTime? nextChargeDate,
    String? cardLast4,
    String? cardBrand,
    SubscriptionStatus? status,
    bool? isGhostSub,
    bool? hasPriceChanged,
    double? previousAmountCad,
    DateTime? firstChargedDate,
    String? cancelUrl,
    double? usageScore,
  }) {
    return Subscription(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      amountCad: amountCad ?? this.amountCad,
      billingCycle: billingCycle ?? this.billingCycle,
      nextChargeDate: nextChargeDate ?? this.nextChargeDate,
      cardLast4: cardLast4 ?? this.cardLast4,
      cardBrand: cardBrand ?? this.cardBrand,
      status: status ?? this.status,
      isGhostSub: isGhostSub ?? this.isGhostSub,
      hasPriceChanged: hasPriceChanged ?? this.hasPriceChanged,
      previousAmountCad: previousAmountCad ?? this.previousAmountCad,
      firstChargedDate: firstChargedDate ?? this.firstChargedDate,
      cancelUrl: cancelUrl ?? this.cancelUrl,
      usageScore: usageScore ?? this.usageScore,
    );
  }
}
