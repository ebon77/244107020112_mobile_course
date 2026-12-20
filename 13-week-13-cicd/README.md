# 13-week-13-cicd

Contoh project Flutter untuk demonstrasi CI/CD dengan GitHub Actions.

## Alur CI/CD

```
Push / Pull Request ke branch `main`
         │
         ▼
GitHub Actions (ubuntu-latest)
         │
         ▼
1. Flutter pub get
2. Dart format check
3. Flutter analyze
4. Flutter test (dengan coverage)
5. Build APK & App Bundle (release)
         │
         ▼
Artefak `android-builds` (APK + AAB)
```

## Skema Versioning

| Komponen | Keterangan |
|----------|------------|
| `MAJOR` | Perubahan signifikan API/fitur utama |
| `MINOR` | Penambahan fitur yang tidak memecah kompatibilitas |
| `PATCH` | Perbaikan bug, perbaikan dokumentasi |
| `BUILD` | Nomor build otomatis setiap release |

Contoh rencana tag:
- `v1.0.0` – Rilis pertama (baseline)
- `v1.1.0` – Penambahan fitur pengujian integrasi

## Pemeriksaan yang Dijalankan

| Langkah | Perintah | Status |
|---------|----------|--------|
| Format kode | `dart format --output=none --set-exit-if-changed .` | ✅ |
| Analisis statis | `flutter analyze --fatal-infos` | ✅ |
| Unit/Widget test | `flutter test --coverage` | ✅ |
| Build APK | `flutter build apk --release` | ✅ |
| Build AAB | `flutter build appbundle --release` | ✅ |

## Output asli (verifikasi lokal)

```text
$ dart format --output=none --set-exit-if-changed .
Formatted 0 files in 0.01 seconds.

$ flutter analyze --fatal-infos
Analyzing 13-week-13-cicd...
No issues found!

$ flutter test --coverage
00:01 +1: All tests passed!
```

## Risiko Keamanan yang Ditinggalkan

1. **Signing Key/Keystore** belum dikonfigurasi. Untuk rilis produksi, tambahkan `key-store` di Android Studio atau gunakan GitHub Secrets (`KEYSTORE_PASSWORD`, `KEY_ALIAS`, `KEY_PASSWORD`) untuk signing otomatis.
2. **Batasan `--dart-define`** dapat memerlukan variabel lingkungan (seperti API endpoint). Hindari hardcode, gunakan `flutter build --dart-define=API_URL=...`.
3. **Isolasi Secret**: Semua rahasia harus ditempatkan di **GitHub Secrets**, tidak di source code.

## Status Eksekusi Pipeline

> ⏳ **Catatan**: Status GitHub Actions dan unduhan artefak harus diverifikasi setelah `git push` ke remote repository.

## Refleksi (sudut pandang saya)

1. **Masalah yang paling mungkin ditemukan otomatis sebelum merge:**
   Kesalahan sintaks atau indentation yang tidak konsisten di kode (deteksi otomatis oleh `dart format`), serta penggunaan API yang sudah tidak digunungi atau menggunakan lint yang tidak disararkan (`flutter analyze --fatal-infos`). Tanpa CI/CD, maka-mua ini baru terungkap saat build di perangkat fisik atau saat developer lain mencoba menjalankan proyek.

2. **Informasi yang saya butuhkan untuk menyelidiki build yang gagal:**
   Log lengkap dari job di tab **Actions** GitHub, terutama output dari langkah `flutter analyze` atau `flutter test`. Jika build gagal karena signing key, saya perlu mengakses GitHub Secrets untuk memvalidasi `KEYSTORE_PASSWORD` dan file keystore yang di-upload. Selain itu, saya perlu memeriksa apakah Flutter channel masih `stable` dan versi Android SDK di dalam container masih kompatibel.

3. **Bagian yang masih perlu persetujuan atau pemeriksaan manual sebelum rilis:**
   - Penambahan fingerprinting version di `pubspec.yaml` (misalnya `version: 1.0.0+1`) sebelum tagging `v1.0.0`.
   - Verifikasi bahwa semua unit test mencakup business logic utama.
   - Penyisihan artefak build yang tidak diperlukan di folder `build/` sebelum tag resmi.
   - Persetujuan manual pada **Pull Request** oleh reviewer tim untuk memastikan quality sebelum merge ke `main`.