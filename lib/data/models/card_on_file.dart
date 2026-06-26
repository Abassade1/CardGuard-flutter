import 'package:flutter/foundation.dart';

@immutable
class CardOnFile {
  const CardOnFile({
    required this.id,
    required this.last4,
    required this.brand,
    required this.bankName,
    required this.activeSubCount,
    required this.monthlyTotalCad,
    required this.linkedAt,
  });

  final String id;
  final String last4;
  final String brand;
  final String bankName;
  final int activeSubCount;
  final double monthlyTotalCad;
  final DateTime linkedAt;
}
