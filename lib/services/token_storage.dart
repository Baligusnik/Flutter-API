import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenStorage {
  TokenStorage({FlutterSecureStorage? storage})
      : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  static const _tokenKey = 'auth_token';
  static const _dashboardTokenKey = 'dashboard_token';
  static const _nameKey = 'user_name';
  static const _emailKey = 'user_email';

  Future<void> saveSession({
    required String token,
    String? dashboardToken,
    required String name,
    required String email,
  }) async {
    await _storage.write(key: _tokenKey, value: token);
    await _storage.write(
        key: _dashboardTokenKey, value: dashboardToken ?? token);
    await _storage.write(key: _nameKey, value: name);
    await _storage.write(key: _emailKey, value: email);
  }

  Future<String?> getToken() => _storage.read(key: _tokenKey);

  Future<String?> getDashboardToken() => _storage.read(key: _dashboardTokenKey);

  Future<Map<String, String?>> getUser() async {
    final name = await _storage.read(key: _nameKey);
    final email = await _storage.read(key: _emailKey);
    return {'name': name, 'email': email};
  }

  Future<void> clearSession() async {
    await _storage.delete(key: _tokenKey);
    await _storage.delete(key: _dashboardTokenKey);
    await _storage.delete(key: _nameKey);
    await _storage.delete(key: _emailKey);
  }
}
