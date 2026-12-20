# Threat Model (OWASP Mobile Top 10 - 2024)

Dokumen ini memetakan risiko keamanan aplikasi seluler berdasarkan standar OWASP Mobile Top 10 (2024).

## 1. Pemetaan OWASP Mobile Top 10 (2024)
- **M1: Improper Credential Usage:** Penanganan token autentikasi yang salah di memori atau penyimpanan.
- **M2: Inadequate Supply Chain:** Ketergantungan pada pustaka pihak ketiga yang memiliki kerentanan (*vulnerabilities*).
- **M3: Insecure Authentication/Authorization:** Validasi sesi atau hak akses yang lemah di klien.
- **M4: Insufficient Input/Output Validation:** Kegagalan memvalidasi input dari luar atau sanitasi output.
- **M5: Insecure Communication:** Transport data tanpa enkripsi kuat atau rentan terhadap *Man-in-the-Middle* (MitM).
- **M6: Inadequate Privacy Controls:** Pengumpulan data pribadi yang berlebihan atau tanpa izin (melanggar UU PDP).
- **M7: Insufficient Binary Protection:** Kurangnya *code obfuscation* atau proteksi terhadap *reverse engineering*.
- **M8: Security Misconfiguration:** Pengaturan manifest Android yang terlalu longgar (`allowBackup=true`, `usesCleartextTraffic=true`).
- **M9: Insecure Storage:** Penyimpanan token atau data sensitif di *SharedPreferences* atau direktori publik tanpa enkripsi.
- **M10: Insufficient Cryptography:** Penggunaan algoritma kriptografi yang sudah usang atau kunci enkripsi yang ditempel di kode (*hardcoded*).

## 2. Tabel Aset dan Penilaian Risiko
| ID Aset | Nama Aset | Ancaman Relevan | Kontrol Eksisting | Likelihood | Impact | Risiko Awal | Mitigasi Tambahan |
|---------|-----------|-----------------|-------------------|------------|--------|-------------|-------------------|
| AST-01 | Token Autentikasi (JWT) | M1, M9 | *SharedPreferences* standar | High | High | **Critical** | Migrasi ke `flutter_secure_storage` (EncryptedSharedPreferences / Keychain). |
| AST-02 | Komunikasi API & Data Transit | M5 | HTTP polos / tanpa pinning | Medium | High | **High** | Wajibkan HTTPS, aktifkan `network_security_config.xml`, dan sediakan helper pinning Dio. |
| AST-03 | Konfigurasi Build & Binary | M7, M8 | Debug flags aktif, manifest default | Medium | Medium | **Medium** | Set `allowBackup="false"`, `usesCleartextTraffic="false"`, terapkan `--obfuscate --split-debug-info`. |
| AST-04 | Data Pengguna & PII | M6 | Logging bebas di console | High | Medium | **High** | Terapkan pembatasan log dengan `kDebugMode` guard, hapus PII dari log. |
| AST-05 | Dependensi Pihak Ketiga | M2 | Versi paket tidak dikunci | Medium | Medium | **Medium** | Jalankan audit rutin (`flutter pub outdated`, `flutter pub deps`) dan batasan versi ketat. |
