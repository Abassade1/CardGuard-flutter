import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'api_endpoints.dart';

const _storage = FlutterSecureStorage();
const _tokenKey = 'auth_token';
const _refreshKey = 'refresh_token';

Future<void> saveTokens({
  required String accessToken,
  String? refreshToken,
}) async {
  await _storage.write(key: _tokenKey, value: accessToken);
  if (refreshToken != null) {
    await _storage.write(key: _refreshKey, value: refreshToken);
  }
}

Future<void> clearTokens() async {
  await _storage.delete(key: _tokenKey);
  await _storage.delete(key: _refreshKey);
}

Future<String?> getAccessToken() => _storage.read(key: _tokenKey);

Dio createDioClient() {
  final dio = Dio(
    BaseOptions(
      baseUrl: ApiEndpoints.baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await getAccessToken();
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        handler.next(options);
      },
      onError: (error, handler) async {
        if (error.response?.statusCode == 401) {
          final refreshToken = await _storage.read(key: _refreshKey);
          if (refreshToken != null) {
            try {
              final refreshResponse = await Dio().post<Map<String, dynamic>>(
                '${ApiEndpoints.baseUrl}${ApiEndpoints.authRefresh}',
                data: {'refresh_token': refreshToken},
              );
              final newToken =
                  refreshResponse.data?['access_token'] as String?;
              if (newToken != null) {
                await saveTokens(accessToken: newToken);
                error.requestOptions.headers['Authorization'] =
                    'Bearer $newToken';
                final retryResponse = await dio.fetch<dynamic>(error.requestOptions);
                return handler.resolve(retryResponse);
              }
            } catch (_) {
              await clearTokens();
            }
          }
        }
        handler.next(error);
      },
    ),
  );

  return dio;
}
