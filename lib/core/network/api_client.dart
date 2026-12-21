import 'dart:io' show Platform;
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

String resolveApiBaseUrl() {
  const override = String.fromEnvironment('API_BASE_URL');
  if (override.isNotEmpty) return override;
  if (!kIsWeb && Platform.isAndroid) {
    return 'http://10.0.2.2:5001/api/v1';
  }
  return 'http://localhost:5001/api/v1';
}

final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: resolveApiBaseUrl(),
      connectTimeout: const Duration(seconds: 12),
      receiveTimeout: const Duration(seconds: 15),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) async {
        final prefs = await SharedPreferences.getInstance();
        final token = prefs.getString('cd_access_token');
        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
      onError: (error, handler) async {
        if (error.response?.statusCode == 401 &&
            !error.requestOptions.path.contains('/auth/')) {
          final prefs = await SharedPreferences.getInstance();
          final refresh = prefs.getString('cd_refresh_token');
          if (refresh != null && refresh.isNotEmpty) {
            try {
              final refreshRes = await Dio(
                BaseOptions(baseUrl: resolveApiBaseUrl()),
              ).post('/auth/refresh', data: {'refreshToken': refresh});
              final newAccess = refreshRes.data['data']['accessToken'] as String;
              final newRefresh = refreshRes.data['data']['refreshToken'] as String;
              await prefs.setString('cd_access_token', newAccess);
              await prefs.setString('cd_refresh_token', newRefresh);
              error.requestOptions.headers['Authorization'] = 'Bearer $newAccess';
              final retry = await dio.fetch(error.requestOptions);
              return handler.resolve(retry);
            } catch (_) {
              await prefs.remove('cd_access_token');
              await prefs.remove('cd_refresh_token');
            }
          }
        }
        return handler.next(error);
      },
    ),
  );

  return dio;
});
