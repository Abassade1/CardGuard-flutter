import 'package:dio/dio.dart';

import '../network/api_endpoints.dart';
import '../network/dio_client.dart';

class ApiService {
  ApiService() : _dio = createDioClient();

  final Dio _dio;

  // ── Auth ──
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '${ApiEndpoints.baseUrl}/auth/login',
      data: {'email': email, 'password': password},
    );
    return response.data!;
  }

  Future<Map<String, dynamic>> signUp({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    String? phone,
    String? referralCode,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '${ApiEndpoints.baseUrl}/auth/signup',
      data: {
        'first_name': firstName,
        'last_name': lastName,
        'email': email,
        'password': password,
        if (phone != null) 'phone': phone,
        if (referralCode != null) 'referral_code': referralCode,
      },
    );
    return response.data!;
  }

  Future<Map<String, dynamic>> loginWithGoogle(String idToken) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '${ApiEndpoints.baseUrl}/auth/google',
      data: {'id_token': idToken},
    );
    return response.data!;
  }

  Future<void> sendPasswordReset(String email) async {
    await _dio.post<void>(
      '${ApiEndpoints.baseUrl}/auth/forgot-password',
      data: {'email': email},
    );
  }

  Future<void> resetPassword({
    required String token,
    required String newPassword,
  }) async {
    await _dio.post<void>(
      '${ApiEndpoints.baseUrl}/auth/reset-password',
      data: {'token': token, 'password': newPassword},
    );
  }

  Future<void> logout() async {
    await _dio.post<void>('${ApiEndpoints.baseUrl}/auth/logout');
  }

  // ── Subscriptions ──
  Future<List<dynamic>> getSubscriptions() async {
    final response = await _dio.get<List<dynamic>>(
      '${ApiEndpoints.baseUrl}${ApiEndpoints.subscriptions}',
    );
    return response.data!;
  }

  Future<Map<String, dynamic>> getSubscription(String id) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '${ApiEndpoints.baseUrl}${ApiEndpoints.subscriptions}/$id',
    );
    return response.data!;
  }

  Future<void> updateSubscriptionStatus(String id, String status) async {
    await _dio.patch<void>(
      '${ApiEndpoints.baseUrl}${ApiEndpoints.subscriptions}/$id',
      data: {'status': status},
    );
  }

  // ── Alerts ──
  Future<List<dynamic>> getAlerts() async {
    final response = await _dio.get<List<dynamic>>(
      '${ApiEndpoints.baseUrl}${ApiEndpoints.alerts}',
    );
    return response.data!;
  }

  Future<void> markAlertRead(String id) async {
    await _dio.patch<void>(
      '${ApiEndpoints.baseUrl}${ApiEndpoints.alerts}/$id/read',
    );
  }

  Future<void> markAllAlertsRead() async {
    await _dio.post<void>(
      '${ApiEndpoints.baseUrl}${ApiEndpoints.alerts}/mark-all-read',
    );
  }

  // ── Cards ──
  Future<List<dynamic>> getCards() async {
    final response = await _dio.get<List<dynamic>>(
      '${ApiEndpoints.baseUrl}${ApiEndpoints.cards}',
    );
    return response.data!;
  }

  Future<Map<String, dynamic>> connectCard(String bankId) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '${ApiEndpoints.baseUrl}${ApiEndpoints.bankConnect}',
      data: {'bank_id': bankId},
    );
    return response.data!;
  }

  Future<void> removeCard(String id) async {
    await _dio.delete<void>(
      '${ApiEndpoints.baseUrl}${ApiEndpoints.cards}/$id',
    );
  }

  // ── Profile ──
  Future<Map<String, dynamic>> getProfile() async {
    final response = await _dio.get<Map<String, dynamic>>(
      '${ApiEndpoints.baseUrl}${ApiEndpoints.profile}',
    );
    return response.data!;
  }

  Future<void> updateProfile(Map<String, dynamic> data) async {
    await _dio.patch<void>(
      '${ApiEndpoints.baseUrl}${ApiEndpoints.profile}',
      data: data,
    );
  }

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    await _dio.post<void>(
      '${ApiEndpoints.baseUrl}/auth/change-password',
      data: {
        'current_password': currentPassword,
        'new_password': newPassword,
      },
    );
  }

  Future<void> deleteAccount() async {
    await _dio.delete<void>(
      '${ApiEndpoints.baseUrl}${ApiEndpoints.profile}',
    );
  }

  Future<void> exportData() async {
    await _dio.post<void>(
      '${ApiEndpoints.baseUrl}${ApiEndpoints.profile}/export',
    );
  }
}
