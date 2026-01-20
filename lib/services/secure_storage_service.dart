import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  static const _storage = FlutterSecureStorage();

  // Save token securely
  static Future<void> saveToken(String token) async {
    await _storage.write(key: 'auth_token', value: token);
  }

  // Get saved token
  static Future<String?> getToken() async {
    return await _storage.read(key: 'auth_token');
  }

  // Delete token (for logout)
  static Future<void> deleteToken() async {
    await _storage.delete(key: 'auth_token');
  }
}
