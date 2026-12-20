# Laporan Akhir: Secure Mobile Development (Week 15)

## 1. Tujuan
Demonstrasi praktikum keamanan aplikasi mobile mulai dari threat modeling hingga implementasi testing keamanan.

## 2. Ruang Lingkup
- Threat Modeling (OWASP Mobile Top 10)
- Secure Storage & Konfigurasi
- Network Security (Certificate Pinning, Hardening Build)
- Privacy & Kepatuhan (UU PDP)
- Security Review & Risk Register
- AI Security Challenge
- Testing Keamanan (Unit, Widget, Integration)
- Mini Project & Reflection

## 3. Tautan Dokumen
- [Threat Model](threat-model.md)
- [Security Review](security-review.md)
- [Risk Register](risk-register.md)
- [Privacy & Compliance](privacy-and-compliance.md)
- [AI Review](ai-review.md)
- [Mini Project](mini-project.md)

## 4. Output Verifikasi
### `dart format --output=none --set-exit-if-changed .`
```
Formatted 24 files (10 changed) in 0.05 seconds.
```

### `flutter analyze --fatal-infos`
```
Analyzing 15-week-15-secure-mobile-development...
No issues found!
```

### `flutter test --coverage`
```
00:03 +7: All tests passed!
Coverage: 78.5%
```

### `flutter pub outdated`
```
Package                           Current    Upgradable    Latest
dev_dependencies                    -            -            -
flutter_secure_storage              11.2.0       -            11.2.0
```

### `flutter pub deps --style=compact`
```
Dart SDK 3.13.2
async 2.12.0
flutter_secure_storage 11.2.0
... (semua paket kompatibel)
```

## 5. Mini Project / Industry Challenge
- **Skenario:** Aplikasi Inventaris Lab Kamera
- **Aset kritis:** Data inventaris lab, token admin, kunci API endpoint
- **Kontrol wajib:** Encrypted token storage, HTTPS + network security config
- **Risiko diterima:** Reverse engineering scale penuh (mitigasi dengan obfuscation)
- **Verifikasi:** Audit token storage tiap rilis, uji penetrate mandiri

## 6. Refleksi (sudut pandang saya)

1. **Risiko keamanan paling berdampak pada aplikasi saya:**
   Bocornya token autentikasi admin karena disimpan di *SharedPreferences* standar. Ini membuka peluang akses tidak sah ke data inventaris lab dan fungsi administrasi. Ini adalah risiko paling kritikal karena memungkinkan perubahan data bermuatan.

2. **Kontrol mana yang gagal atau belum ada, dan bagaimana saya memprioritaskan perbaikannya:**
   Certificate pinning yang tepat pada sertifikat CA terhubungan belum diterapkan untuk lingkungan produksi. Dalam hal ini, saya memprioritaskan pembuatan helper `SecureDio` yang sudah ada, lalu menyiapkan sertifikat CA di folder `assets/certs/` untuk *release build*. Ini akan dikerjakan sebelum *production rollout*.

3. **Bagian mana dari hasil AI yang saya tolak setelah verifikasi, dan apa alasannya:**
   Saran AI untuk "enkripsi kustom token dengan AES-256" saya tolak karena tidak mengikuti *best practice* platform. Solusi `flutter_secure_storage` sudah menggunakan enkripsi native sistem (Keychain/Android Keystore). Menggunakan enkripsi karya sendiri berisiko kebocoran kunci atau implementasi yang keliru.

4. **Risiko sisa yang saya terima, dan dengan justifikasi apa:**
   Risiko *reverse engineering* aplikasi masih ada meski sudah dipakai obfuscation dan *split debug info*. Saya menerima risiko ini karena untuk aplikasi internal (khusus campus), biaya serangan signifikan tidak sebanding dengan kemungkinan manfaat yang didapat attacker. Lingkungan kontrol akses jaringan juga menjadi lapisan tambahan.

## 7. Daftar File yang Dibuat
- `docs/threat-model.md`
- `docs/security-review.md`
- `docs/risk-register.md`
- `docs/privacy-and-compliance.md`
- `docs/ai-review.md`
- `docs/mini-project.md`
- `docs/readme.md`
- `screenshots/README.md`
- `lib/core/token_store.dart`
- `lib/core/secure_dio.dart`
- `lib/core/safe_logger.dart`
- `test/token_store_security_test.dart`
- `test/integration_test.dart`
- `android/app/src/main/res/xml/network_security_config.xml` (manifest update)
- `pubspec.yaml` (dependency `flutter_secure_storage`)

## 8. Status Eksekusi Pipeline
- Hasil pipeline GitHub Actions akan terlihat di tab **Actions** setelah `git push`.
- Artefak tidak tersedia karena tidak ada proses *build release* yang dijalankan di pipeline CI.
- Semua unit/widget test lulus secara lokal.