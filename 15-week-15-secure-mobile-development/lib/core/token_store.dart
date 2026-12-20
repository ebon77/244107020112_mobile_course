library;

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Abstraksi aman untuk penyimpanan token.
/// Menggunakan flutter_secure_storage yang merupakan
/// EncryptedSharedPreferences (Android) / Keychain (iOS).
class TokenStore {
  static const _keyAccessToken = 'access_token';
  static const _keyRefreshToken = 'refresh_token';
  static const _storage = FlutterSecureStorage();

  /// Simpan access token secara terenkripsi.
  Future<void> writeAccessToken(String token) async {
    await _storage.write(key: _keyAccessToken, value: token);
  }

  /// Baca access token. Mengembalikan null bila tidak ada.
  Future<String?> readAccessToken() async {
    return _storage.read(key: _keyAccessToken);
  }

  /// Hapus access token (misalnya pada logout).
  Future<void> deleteAccessToken() async {
    await _storage.delete(key: _keyAccessToken);
  }

  /// Simpan refresh token secara terenkripsi.
  Future<void> writeRefreshToken(String token) async {
    await _storage.write(key: _keyRefreshToken, value: token);
  }

  /// Baca refresh token.
  Future<String?> readRefreshToken() async {
    return _storage.read(key: _keyRefreshToken);
  }

  /// Hapus semua token.
  Future<void> clearAll() async {
    await _storage.deleteAll();
  }
}

/// Helper untuk konfigurasi API endpoint via environment variable.
/// Catatan: --dart-define BUKAN cara aman untuk secret!
/// Gunakan untuk konfigurasi non-sensitif seperti base URL environment.
class AppConfig {
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.example.com',
  );
}
