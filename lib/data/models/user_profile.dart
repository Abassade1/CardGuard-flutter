import 'package:flutter/foundation.dart';

@immutable
class UserProfile {
  const UserProfile({
    required this.id,
    required this.email,
    required this.name,
    required this.plan,
    this.planRenewalDate,
  });

  final String id;
  final String email;
  final String name;
  final String plan;
  final DateTime? planRenewalDate;
}
