library;

import 'package:flutter/foundation.dart';

/// Helper untuk logging aman agar tidak membocorkan PII/sensitif.
class SafeLogger {
  static void log(String message) {
    if (kDebugMode) {
      // Pastikan pesan tidak mengandung string sensitif
      // Contoh: sensor PII sebelum cetak
      final sanitized = _sanitize(message);
      debugPrint('[SECURE_LOG]: $sanitized');
    }
  }

  static String _sanitize(String message) {
    // Implementasi sederhana pembersihan string sensitif
    // Di produksi, gunakan Regex untuk filter pola seperti token/email
    return message.replaceAll(
      RegExp(r'access_token:.*'),
      'access_token: [REDACTED]',
    );
  }
}
