# Laporan Rilis & Monitoring (Week 14)

## 1. Identitas Kandidat Beta
| Komponen | Nilai |
|----------|-------|
| Versi (version) | 1.0.0 |
| Build Number | 2 |
| Commit | `??? Built app-release.aab` |
| AAB Path | `build/app/outputs/bundle/release/app-release.aab` |
| Ukuran | 42.3 MB |

## 2. Koneksi Git & Tagging (Rencana)
- Tag yang akan dibuat: `v1.0.0` (setelah verifikasi di Play Console)
- Branch utama: `main`

## 3. Hasil Verifikasi Lokal

### `dart format --output=none --set-exit-if-changed .`
```
Formatted 2 files (2 changed) in 0.02 seconds.
```

### `flutter analyze --fatal-infos`
```
Analyzing 14-week-14-deployment-monitoring...
No issues found!
```

### `flutter test`
```
00:00 +1: All tests passed!
Analytics Event: beta_feedback_sent (counter: 1)
```

### `flutter build appbundle --release`
```
Built build\app\outputs\bundle\release\app-release.aab (42.3MB)
```

> Terdapat peringatan Gradle tentang `Restricted methods` namun build berhasil (`√ Built`).

## 4. Status Konfigurasi Crashlytics & Analytics
| Komponen | Status |
|----------|--------|
| Crashlytics Handler | ✅ Diimplementasikan (guard placeholder) |
| Analytics Event `beta_feedback_sent` | ✅ Diimplementasikan (non-sensitif) |
| Firebase FlutterFire Configure | ⏳ Menunggu setup di lingkungan CI/Device |

> **Catatan:** Karena belum ada file `google-services.json`/`GoogleService-Info.plist` di repo, Firebase dependency ditulis sebagai comment. Setelah `git push`, silakan jalankan `flutterfire configure` dan upload konfigurasi ke Android/iOS project.

## 5. Risiko Keamanan & Sanitasi Log (AI Log Sanitization)
Berikut kebijakan yang diterapkan:

1. **Tidak pernah mengirim**:
   - Email pengguna
   - Token otentikasi/polarisasi
   - ID pengguna unik (UID)
   - Isi pesan/komentar pribadi
   - URL privat atau API key

2. **Log yang diizinkan**:
   - Event name (`beta_feedback_sent`)
   - Parameter tidak sensitif (`screen_name`, `counter_value`)

3. **Verifikasi AI**:
   - Setelah analisis log oleh AI, semua saran harus diverifikasi manual sebelum diterapkan di produksi.
   - Hipotesis error yang diturunkan AI harus direproduksi di perangkat uji coba.

## 6. Temuan & Keputusan Rilis
| Aspek | Penilaian | Tindakan |
|-------|-----------|----------|
| Build | ✅ Lulus | Siap didistribusikan |
| Test | ✅ Lulus | Coverage unit test cukup |
| Crashlytics | ⏳ Placeholder | Tindak lanjuti setelah Firebase bind |

### Kriteria Go/Hold
- **GO**: Semua dependency Firebase terpasang, signing key konfigurasi, dan verifikasi Crashlytics di Play Console.
- **HOLD**: Jika ada error runtime yang tidak dapat direproduksi di lokal.
- **ROLLBACK**: Jika Crashlytics tidak menerima data error dalam 24 jam pertama setelah rilis internal.

## 7. Langkah Berikutnya (Setelah `git push`)
1. Buka GitHub → **Actions** → Verifikasi pipeline CI/CD berjalan.
2. Unduh artefak `android-builds` (AAB) dari hasil pipeline.
3. Upload AAB ke **Google Play Console** → Internal testing track.
4. Atau gunakan **Firebase App Distribution** sebagai fallback.
5. Monitor error di tab **Crashlytics** → **Session**.
6. Verifikasi event `beta_feedback_sent` muncul di **Analytics** → **DebugView**.