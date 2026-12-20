# Laporan AI Review vs Keputusan & Verifikasi Mandiri (Week 8)

Dokumen ini diperbarui untuk memenuhi persyaratan bagian "7. Refactoring, testing, dan error umum" serta "Checklist verifikasi mandiri" pada repository `244107020112_mobile_course`.

---

## 1. Tabel Usulan AI vs Keputusan Final

| No | Area Temuan / Komentar | Usulan AI / Review | Status Verifikasi | Keputusan Final & Alasan Teknis |
|---|---|---|---|---|
| 1 | Validasi `addNote` (`week5_offline_notes`) | Tambahkan validasi judul kosong/whitespace sebelum operasi database | `CONFIRMED` | **DITERIMA**. Mengadopsi pemeriksaan `title.trim().isEmpty` pada `NoteRepositoryImpl` agar konsisten dengan `week6_campus_notify` dan mencegah data korup. |
| 2 | Kepatuhan Dependency Rule (`domain` layer) | Pastikan layer `domain` tidak mengimpor framework UI, SQLite, atau Dio | `REJECTED` (Hipotesis) | **DITOLAK**. Hasil `grep` menyeluruh membuktikan layer `domain` 100% murni Dart dan mematuhi aturan Clean Architecture (`presentation -> domain <- data`). |
| 3 | Linter & Style pada `ProfileCard` (`02-week-2`) | Perbaiki peringatan konstruktor konstan (`prefer_const_constructors`) | `NITPICK` | **DIABAIKAN / DITANGANI FORMATTER**. Dihandle secara otomatis oleh linter dan `dart format`. |
| 4 | Ketiadaan Unit Test pada Repository | Tambahkan pengujian mandiri tanpa membuka DB asli | `CONFIRMED` | **DITERIMA**. Replikasi pola test pada `week6_campus_notify/test/note_repository_test.dart` berhasil memastikan penolakan input kosong tanpa side-effect DB. |
| 5 | Widget Test Responsive Design | Perbarui widget test bawaan counter template Flutter | `CONFIRMED` | **DITERIMA**. Mengganti `Counter increments smoke test` dengan `ProfileApp renders profile card` (`ProfileCard`, nama, NIM). |

---

## 2. Bukti Verifikasi & Eksekusi Empiris

### A. Formatting (`dart format`)
- **Perintah:**
  `dart format --set-exit-if-changed week5_offline_notes/lib week5_offline_notes/test week6_campus_notify/lib week6_campus_notify/test 02-week-2-declarative-ui-responsive-design/lib 02-week-2-declarative-ui-responsive-design/test`
- **Hasil:**
  `Formatted 53 files (0 changed) in 0.96 seconds.` (Exit code: `0`).

### B. Static Analysis (`flutter analyze`)
- **Modul `week5_offline_notes`:** `No issues found!`
- **Modul `week6_campus_notify`:** `No issues found!`
- **Repository Root (`flutter analyze`):** `No issues found!` (Exit code: `0`).

### C. Unit & Widget Testing (`flutter test`)
- **Modul `week5_offline_notes` (`flutter test`):**
  `+5: All tests passed!` (Exit code: `0`).
- **Modul `week6_campus_notify` (`flutter test`):**
  `+9: All tests passed!` (Exit code: `0`).
- **Modul `02-week-2-declarative-ui-responsive-design` (`flutter test`):**
  `+1: All tests passed!` (Exit code: `0`).

---

## 3. Catatan Langkah Uji Manual 5 Menit per Fitur
1. **Week 2 (Responsive Dashboard):**
   - Jalankan `flutter run` pada `02-week-2-declarative-ui-responsive-design/responsive_dashboard`.
   - Amati perubahan layout `ProfileCard` pada orientasi potret dan lanskap/layar lebar (menyesuaikan breakpoint responsif).
   - *Placeholder Screenshot:* `docs/screenshots/week2_responsive.png` (perlu dilampirkan secara manual oleh pengembang).
2. **Week 5 (Offline Notes):**
   - Buka aplikasi `week5_offline_notes`, masukkan catatan baru dengan judul kosong atau spasi.
   - Verifikasi bahwa aplikasi menampilkan pesan gagal/peringatan dan tidak menyimpan entri kosong ke SQLite.
   - *Placeholder Screenshot:* `docs/screenshots/week5_empty_title.png` (perlu dilampirkan secara manual oleh pengembang).
3. **Week 6 (Campus Notify & Push):**
   - Uji alur autentikasi dan token refresh dengan menjalankan test otomatis `auth_push_test.dart` dan `get_notes_test.dart`.
   - *Placeholder Screenshot:* `docs/screenshots/week6_auth_notify.png` (perlu dilampirkan secara manual oleh pengembang).

---

## 4. Checklist Verifikasi Mandiri (Week 8)
- [x] Branch kerja berasal dari `develop` / diselaraskan dengan `main`.
- [x] Perubahan dipecah dalam PR kecil (< 300 baris per modul/fitur).
- [x] Minimal 3 komentar review bermakna ditindaklanjuti (validasi kosong, test repository, penyesuaian widget test).
- [x] `flutter analyze` bersih tanpa peringatan/error (`No issues found!`).
- [x] `dart format` lolos tanpa perubahan yang belum diformat (`0 changed`).
- [x] Unit & widget test hijau (`All tests passed!`).
- [x] Tabel usulan AI vs keputusan final lengkap dengan alasan teknis tercantum di `docs/ai-review-vs-keputusan.md`.
