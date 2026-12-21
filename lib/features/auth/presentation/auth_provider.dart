import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/network/api_client.dart';

class AuthUser {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String role;
  final int loyaltyPoints;

  const AuthUser({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.role = 'CUSTOMER',
    this.loyaltyPoints = 0,
  });

  factory AuthUser.fromJson(Map<String, dynamic> json) => AuthUser(
        id: json['id'] as String,
        name: json['name'] as String? ?? 'Guest',
        email: json['email'] as String? ?? '',
        phone: json['phone'] as String?,
        role: json['role'] as String? ?? 'CUSTOMER',
        loyaltyPoints: (json['loyaltyPoints'] as num?)?.toInt() ?? 0,
      );
}

class AuthState {
  final AuthUser? user;
  final bool loading;
  final String? error;

  const AuthState({this.user, this.loading = false, this.error});

  bool get isAuthenticated => user != null;
}

class AuthNotifier extends StateNotifier<AuthState> {
  final Dio _dio;
  AuthNotifier(this._dio) : super(const AuthState(loading: true)) {
    restoreSession();
  }

  Future<void> restoreSession() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('cd_access_token');
      if (token == null || token.isEmpty) {
        state = const AuthState();
        return;
      }
      final res = await _dio.get('/auth/me');
      state = AuthState(user: AuthUser.fromJson(res.data['data']));
    } catch (_) {
      state = const AuthState();
    }
  }

  Future<bool> login(String email, String password) async {
    state = const AuthState(loading: true);
    try {
      final res = await _dio.post('/auth/login', data: {'email': email, 'password': password});
      await _saveTokens(res.data['data']);
      state = AuthState(user: AuthUser.fromJson(res.data['data']['user']));
      return true;
    } on DioException catch (e) {
      state = AuthState(error: e.response?.data?['message']?.toString() ?? 'Login failed');
      return false;
    }
  }

  Future<bool> register(String name, String email, String password, String? phone) async {
    state = const AuthState(loading: true);
    try {
      final res = await _dio.post('/auth/register', data: {
        'name': name,
        'email': email,
        'password': password,
        if (phone != null && phone.isNotEmpty) 'phone': phone,
      });
      await _saveTokens(res.data['data']);
      state = AuthState(user: AuthUser.fromJson(res.data['data']['user']));
      return true;
    } on DioException catch (e) {
      state = AuthState(error: e.response?.data?['message']?.toString() ?? 'Registration failed');
      return false;
    }
  }

  Future<bool> sendOtp(String identifier) async {
    try {
      await _dio.post('/auth/otp/send', data: {'identifier': identifier});
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<bool> verifyOtp(String identifier, String code) async {
    state = const AuthState(loading: true);
    try {
      final res = await _dio.post('/auth/otp/verify', data: {'identifier': identifier, 'code': code});
      await _saveTokens(res.data['data']);
      state = AuthState(user: AuthUser.fromJson(res.data['data']['user']));
      return true;
    } on DioException catch (e) {
      state = AuthState(error: e.response?.data?['message']?.toString() ?? 'Invalid OTP');
      return false;
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('cd_access_token');
    await prefs.remove('cd_refresh_token');
    state = const AuthState();
  }

  Future<void> _saveTokens(Map<String, dynamic> data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('cd_access_token', data['accessToken'] as String);
    await prefs.setString('cd_refresh_token', data['refreshToken'] as String);
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(ref.watch(dioProvider));
});
