# Dokumentasi Rilis & Monitoring (Week 14)

Modul ini mendemonstrasikan proses *Deployment* dan *Monitoring* aplikasi Flutter, meliputi pembuatan kandidat rilis (`app-release.aab`), pengaturan penanganan error (Crashlytics), pelacakan event non-sensitif (Analytics), serta kebijakan sanitasi data pribadi (PII).

## Ringkasan Dokumen
- [`docs/release-report.md`](docs/release-report.md) — Laporan rilis lengkap, hasil build AAB, verifikasi lokal, dan strategi monitoring.

## Perintah Verifikasi
```bash
dart format --output=none --set-exit-if-changed .
flutter analyze --fatal-infos
flutter test
flutter build appbundle --release
```

## Refleksi (Sudut pandang saya)

1. **Bukti apa yang diperlukan sebelum memperluas distribusi beta?**
   Sebelum memperluas distribusi beta (dari internal testing ke external testing atau production), saya memerlukan bukti dari dashboard Crashlytics bahwa tidak ada *fatal crash* dalam kurun waktu 48 jam pertama, laporan feedback positif dari minimal 5 tester internal, serta konfirmasi bahwa seluruh event Analytics non-sensitif terekam secara akurat tanpa indikasi kebocoran PII.

2. **Bagaimana saya memutuskan untuk menahan atau melanjutkan rilis?**
   Saya memutuskan untuk *menahan* (hold) rilis apabila ditemukan *crash rate* > 1.0% pada sesi pengguna pertama, adanya regresi pada alur utama aplikasi (seperti kegagalan navigasi atau error database lokal), atau ketidaksesuaian versi build. Rilis dilanjutkan (*go*) jika seluruh pemeriksaan statis lolos, tidak ada *crash* kritis, dan metrik stabilitas mencapai 99.5%+.

3. **Data apa yang tidak perlu dikirim ke layanan monitoring?**
   Data yang mutlak tidak perlu dikirim meliputi informasi identitas pribadi (PII) seperti alamat email, nama pengguna, nomor telepon, kredensial/token otentikasi, serta isi input teks bebas dari pengguna. Hal ini penting untuk mematuhi regulasi privasi (GDPR/UU PDP) dan menjaga kepercayaan pengguna.
