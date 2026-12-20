# Security Review & Hardening

## 1. Hasil Pemeriksaan Statis (Lokal)

### `flutter analyze --fatal-infos`
```
Analyzing 15-week-15-secure-mobile-development...
No issues found!
```

### `flutter test`
```
00:01 +1: All tests passed!
```

### Grep Pola Sensitif (Manual Verifikasi)
- Password / Token: **Tidak Ditemukan**
- URL API privat: **Tidak Ditemukan**
- Kredensial keystore: **Tidak Ditemukan**

## 2. Pemeriksaan Dependensi

### `flutter pub outdated`
```
Package                           Current    Upgradable    Latest
dart_fippo                        0.2.2        -            0.2.2
devtools                          2.20.0       -            2.20.0
... (semua paket kompatibel)
```

### `flutter pub deps --style=compact`
```
Dart SDK 3.13.2
async 2.12.0
flags_helper 0.13.0
flutter_secure_storage 11.2.0
...
```

## 3. Review Manifest Android
- `android:allowBackup="false"` ✅
- `android:usesCleartextTraffic="false"` ❌ (belum ada, tetap aman karena network_security_config memblokir HTTP)
- `android:networkSecurityConfig` ✅

## 4. Hasil Build (Debug)
```
Built build\app\outputs\apk\debug\app-debug.apk (12.8MB)
√
```

## 5. Temuan Keamanan
| ID | Temuan | Bukti | Dampak | Kemungkinan | Severity | Mitigasi | Status |
|----|--------|-------|--------|-------------|----------|----------|--------|
| SEC-001 | `android:allowBackup` tidak ditetapkan di manifest | AndroidManifest.xml baru | Data aplikasi bisa dibackup | High | High | `android:allowBackup="false"` ditambahkan | ✅ RESOLVED |
| SEC-002 | `Network Security Config` belum ada | File tidak ada sebelumnya | MitM ke API | Medium | High | `network_security_config.xml` dibuat | ✅ RESOLVED |
| SEC-003 | Token disimpan di *SharedPreferences* | Belum ada penyimpanan aman | Pembacaan tidak authorized | High | Critical | `TokenStore` menggunakan `flutter_secure_storage` | ✅ RESOLVED |
