import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

class AIService {
  AIService({
    FlutterSecureStorage? secureStorage,
    http.Client? httpClient,
  })  : _secureStorage = secureStorage ?? const FlutterSecureStorage(),
        _httpClient = httpClient ?? http.Client();

  static const String _keyApiKey = 'ai_api_key';
  final FlutterSecureStorage _secureStorage;
  final http.Client _httpClient;

  Future<void> saveApiKey(String key) async {
    final trimmed = key.trim();
    if (trimmed.isEmpty) {
      await _secureStorage.delete(key: _keyApiKey);
    } else {
      await _secureStorage.write(key: _keyApiKey, value: trimmed);
    }
  }

  Future<String?> getApiKey() async {
    return await _secureStorage.read(key: _keyApiKey);
  }

  Future<String> ask(String question) async {
    final apiKey = await getApiKey();
    if (apiKey == null || apiKey.isEmpty) {
      throw Exception('API key belum diatur. Harap masukkan API key Gemini di pengaturan.');
    }

    // Privacy guard: block sensitive data transmission
    final sensitivePatterns = [
      r'\b\d{16}\b', // NIK 16 digit
      r'\b08\d{8,11}\b', // Phone number format
    ];
    for (final pattern in sensitivePatterns) {
      if (RegExp(pattern).hasMatch(question)) {
        throw Exception('Pelanggaran Privasi: Pertanyaan mengandung data sensitif (NIK/Nomor Telepon). Sesuai kebijakan privasi, data ini tidak boleh dikirim ke AI.');
      }
    }

    final url = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=$apiKey',
    );

    try {
      final response = await _httpClient.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'contents': [
            {
              'parts': [
                {'text': question}
              ]
            }
          ]
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        try {
          final text = data['candidates'][0]['content']['parts'][0]['text'] as String?;
          if (text != null && text.isNotEmpty) {
            return text;
          } else {
            throw Exception('Format respons AI kosong.');
          }
        } catch (_) {
          throw Exception('Gagal melakukan parsing struktur respons dari Gemini API.');
        }
      } else if (response.statusCode == 401 || response.statusCode == 403) {
        throw Exception('Autentikasi AI gagal: Periksa kembali API Key Anda.');
      } else if (response.statusCode == 429) {
        throw Exception('Layanan AI Sibuk — Batas kuota terlampaui. Coba lagi nanti atau gunakan mode offline.');
      } else {
        throw Exception('Layanan AI Sibuk — Server mengembalikan status error (${response.statusCode}). Coba lagi nanti atau gunakan mode offline.');
      }
    } catch (e) {
      if (e is Exception) {
        rethrow;
      }
      throw Exception('Layanan AI Sibuk — Jaringan gagal atau offline. Coba lagi nanti atau gunakan mode offline.');
    }
  }
}
