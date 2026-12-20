import 'package:flutter_test/flutter_test.dart';
import 'package:ai_feature_integration/ai/ai_service.dart';

void main() {
  group('AI Service & Privacy Tests', () {
    test('Privacy guard blocks NIK transmission', () async {
      final service = AIService();
      expect(
        () async => await service.ask('Tolong cek data NIK saya 3271012345678901'),
        throwsA(isA<Exception>().having(
          (e) => e.toString(),
          'message',
          contains('Pelanggaran Privasi'),
        )),
      );
    });

    test('Privacy guard blocks phone number transmission', () async {
      final service = AIService();
      expect(
        () async => await service.ask('Nomor HP saya 081234567890 tolong catat'),
        throwsA(isA<Exception>().having(
          (e) => e.toString(),
          'message',
          contains('Pelanggaran Privasi'),
        )),
      );
    });

    test('Throws exception when API key is missing', () async {
      final service = AIService();
      expect(
        () async => await service.ask('Halo AI'),
        throwsA(isA<Exception>().having(
          (e) => e.toString(),
          'message',
          contains('API key belum diatur'),
        )),
      );
    });
  });
}
