import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import 'api_service.dart';

class AuthService {
  static const _userKey = 'logged_in_user';

  Future<User> login(String email, String password) async {
    try {
      final api = ApiService();
      final resp = await api.client.post('/auth/login', data: {
        'email': email,
        'password': password,
      });

      final user = User.fromJson(resp.data);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_userKey, jsonEncode(user.toJson()));
      return user;
    } on DioException catch (e) {
      final msg = _dioErrorToMessage(e);
      throw Exception(msg);
    }
  }

  Future<User> register(String name, String email, String password) async {
    try {
      final api = ApiService();
      final resp = await api.client.post('/auth/register', data: {
        'name': name,
        'email': email,
        'password': password,
      });

      final user = User.fromJson(resp.data);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_userKey, jsonEncode(user.toJson()));
      return user;
    } on DioException catch (e) {
      final msg = _dioErrorToMessage(e);
      throw Exception(msg);
    }
  }

  Future<User?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_userKey);
    if (data == null) return null;
    return User.fromJson(jsonDecode(data));
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
  }

  /// Fetches the user profile from the API using the stored JWT token
  /// and updates the locally stored user while preserving the token.
  Future<User> fetchProfileAndUpdate() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_userKey);
    if (data == null) {
      throw Exception('Not logged in');
    }

    final current = User.fromJson(jsonDecode(data));

    try {
      final api = ApiService(token: current.token);
      final resp = await api.client.get('/profile');

    final json = resp.data as Map<String, dynamic>;
    final updated = User(
      id: (json['id'] ?? json['_id'] ?? current.id) as String,
      name: (json['name'] ?? current.name) as String,
      email: (json['email'] ?? current.email) as String,
      token: current.token,
    );

      await prefs.setString(_userKey, jsonEncode(updated.toJson()));
      return updated;
    } on DioException catch (e) {
      throw Exception(_dioErrorToMessage(e));
    }
  }

  String _dioErrorToMessage(DioException e) {
    final data = e.response?.data;
    if (data is Map && data['error'] is String) {
      return data['error'] as String;
    }
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.sendTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return 'Network timeout. Please try again.';
    }
    if (e.type == DioExceptionType.badResponse) {
      return 'Request failed: ${e.response?.statusCode ?? ''}';
    }
    return 'Network error. Please try again.';
  }
}