library;

import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';

/// Contoh konfigurasi Dio dengan Certificate Pinning ketat.
/// Menggunakan SecurityContext tanpa trusted roots bawaan sistem
/// dan menolak sertifikat tak dikenal via badCertificateCallback.
Dio createSecureDio(String baseUrl) {
  final dio = Dio(BaseOptions(baseUrl: baseUrl));

  dio.httpClientAdapter = IOHttpClientAdapter(
    createHttpClient: () {
      // withTrustedRoots: false berarti tidak mempercayai CA root sistem secara otomatis
      final context = SecurityContext(withTrustedRoots: false);

      // Contoh menambahkan sertifikat CA tepercaya dari aset/bytes:
      // context.setTrustedCertificatesBytes(certBytes);

      final client = HttpClient(context: context);
      client.badCertificateCallback =
          (X509Certificate cert, String host, int port) {
            // SELALU return false untuk mencegah serangan Man-in-the-Middle (MitM)
            return false;
          };
      return client;
    },
  );

  return dio;
}
