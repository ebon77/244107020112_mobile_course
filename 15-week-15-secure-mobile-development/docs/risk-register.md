# Risk Register

| Risk ID | Aset Terdampak | Kerentanan / Ancaman | Dampak | Kemungkinan | Tingkat Risiko | Strategi Penanganan | Justifikasi / Catatan |
|---------|----------------|----------------------|--------|-------------|----------------|---------------------|----------------------|
| RSK-01 | Token Sesi | Penyimpanan tanpa enkripsi (*SharedPreferences*) | High | High | **Critical** | Mitigasi | Dipindahkan ke `flutter_secure_storage`. |
| RSK-02 | Komunikasi Jaringan | *Man-in-the-Middle (MitM)* via HTTP / CA palsu | High | Medium | **High** | Mitigasi | Menggunakan HTTPS wajib & Pinning siap via Dio. |
| RSK-03 | Log Aplikasi | Kebocoran PII (Email / Token) ke console | Medium | High | **High** | Mitigasi | Menggunakan `SafeLogger` berkondisi `kDebugMode` dengan redaksi. |
| RSK-04 | Binary & Reverse Engineering | Dekompilasi APK tanpa obfuscation | Medium | Medium | **Medium** | Mitigasi | Diterapkan `--obfuscate --split-debug-info`. |
| RSK-05 | Backup Cloud Otomatis | Data lokal terekspos di Google Drive backup | Medium | Low | **Low** | Mitigasi | Menetapkan `android:allowBackup="false"`. |
