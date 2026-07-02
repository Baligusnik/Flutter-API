import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/api_config.dart';

class AuthUser {
  const AuthUser({
    required this.name,
    required this.email,
  });

  final String name;
  final String email;
}

class AuthResult {
  const AuthResult({
    required this.token,
    this.dashboardToken,
    required this.user,
  });

  final String token;
  final String? dashboardToken;
  final AuthUser user;
}

class AuthException implements Exception {
  const AuthException(this.message);

  final String message;

  @override
  String toString() => message;
}

class AuthService {
  Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      ApiConfig.loginUri(),
      headers: const {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    );

    final Map<String, dynamic> body = _decodeBody(response.body);

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw AuthException(
        body['message']?.toString() ?? 'Login gagal. Periksa email/password.',
      );
    }

    final token = _extractToken(body);
    final dashboardToken = _extractDashboardToken(body);
    final user = _extractUser(body, fallbackEmail: email);

    if (token == null || token.isEmpty) {
      throw const AuthException('Token tidak ditemukan pada response API.');
    }

    return AuthResult(token: token, dashboardToken: dashboardToken, user: user);
  }

  Map<String, dynamic> _decodeBody(String rawBody) {
    try {
      final decoded = jsonDecode(rawBody);
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
      return {};
    } catch (_) {
      return {};
    }
  }

  String? _extractToken(Map<String, dynamic> body) {
    final data = body['data'];

    return body['token']?.toString() ??
        body['access_token']?.toString() ??
        (data is Map ? data['token']?.toString() : null) ??
        (data is Map ? data['access_token']?.toString() : null);
  }

  String? _extractDashboardToken(Map<String, dynamic> body) {
    final data = body['data'];

    return body['dashboard_token']?.toString() ??
        body['sso_token']?.toString() ??
        body['web_token']?.toString() ??
        (data is Map ? data['dashboard_token']?.toString() : null) ??
        (data is Map ? data['sso_token']?.toString() : null) ??
        (data is Map ? data['web_token']?.toString() : null);
  }

  AuthUser _extractUser(
    Map<String, dynamic> body, {
    required String fallbackEmail,
  }) {
    final data = body['data'];
    final user = body['user'] is Map
        ? body['user'] as Map
        : data is Map && data['user'] is Map
            ? data['user'] as Map
            : <String, dynamic>{};

    final name = user['name']?.toString() ?? 'User';
    final email = user['email']?.toString() ?? fallbackEmail;

    return AuthUser(name: name, email: email);
  }
}
