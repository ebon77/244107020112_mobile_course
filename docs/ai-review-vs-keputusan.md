# Laporan AI Review vs Keputusan (Mid Review / PR Branch `develop`)

Dokumen ini berisi hasil review kode, verifikasi empiris, pemeriksaan dependency rule, dan keputusan final untuk perubahan yang sedang dikembangkan pada branch `develop` (termasuk `02-week-2-declarative-ui-responsive-design`, `week5_offline_notes`, dan `week6_campus_notify`).

---

## 1. Ringkasan 5 Temuan AI

| No | Temuan / Area | Level | Status Verifikasi | Deskripsi Singkat |
|---|---|---|---|---|
| 1 | Validasi Judul Kosong pada `addNote` di `week5_offline_notes` | `blocker` | `CONFIRMED` | Modul `week5_offline_notes` belum memvalidasi input kosong/whitespace pada `addNote`, berbeda dengan `week6_campus_notify` yang sudah memiliki validasi dan unit test pendukung. |
| 2 | Ketiadaan Unit Test pada `GetNotes` & `NoteRepository` di `week5_offline_notes` | `blocker` | `CONFIRMED` | Modul `week5_offline_notes` belum menyediakan pengujian otomatis untuk use case `GetNotes` atau repository catatan. |
| 3 | Penggunaan `const` pada Konstruktor `Column` dengan Anak Non-Konstan (`ProfileCard`) | `saran` | `NITPICK` | Terdapat peringatan style/linter terkait konstruktor konstan pada widget anak di dalam `02-week-2-declarative-ui-responsive-design/lib/main.dart` yang dapat ditangani oleh formatter/linter. |
| 4 | Kepatuhan Dependency Rule pada Layer `domain` (`presentation -> domain <- data`) | `blocker` | `REJECTED` | Hipotesis awal bahwa layer `domain` berpotensi melanggar aturan dependensi (mengimpor Flutter/Dio/SQLite) ditolak setelah verifikasi `grep` membuktikan layer `domain` bersih dari dependensi luar. |
| 5 | Penghilangan Widget Test Bawaan Counter pada `02-week-2-declarative-ui-responsive-design` | `saran` | `CONFIRMED` | Penghilangan tes counter bawaan template Flutter dan penggantian dengan `ProfileApp` sudah tepat sesuai fungsionalitas modul responsive design. |

---

## 2. Bukti Verifikasi Tiap Temuan

### Temuan 1 & 2: Validasi & Test di `week5_offline_notes` vs `week6_campus_notify`
- **Perintah Reproduksi / Cek:**
  - `grep -r "trim" week5_offline_notes/lib/features/notes/data/repositories/note_repository_impl.dart` (Hasil: tidak ada validasi trim/kosong).
  - `cd week6_campus_notify; flutter test` (Hasil: `All tests passed!` termasuk `note_repository_test.dart`).
- **Hasil:** `week5_offline_notes` memerlukan adopsi validasi input kosong seperti pada `week6_campus_notify`.

### Temuan 3: Linter & Style pada `ProfileCard`
- **Perintah Reproduksi / Cek:**
  - `flutter analyze`
- **Hasil:** Terdeteksi sebagai peringatan style konstruktor konstan (`prefer_const_constructors` / `unnecessary_const`), yang masuk kategori nitpick dan ditangani secara otomatis oleh linter/formatter.

### Temuan 4: Pemeriksaan Pelanggaran Dependency Rule (`domain` -> Flutter/Dio/SQLite)
- **Perintah Reproduksi / Cek:**
  - `grep -r "package:flutter/" week*/lib/features/*/domain`
  - `grep -r "package:sqflite/" week*/lib/features/*/domain`
  - `grep -r "package:dio/" week*/lib/features/*/domain`
- **Hasil:** Exit code `1` (tidak ditemukan kecocokan sama sekali). Layer `domain` terbukti 100% murni Dart murni tanpa ada pelanggaran aturan dependensi Clean Architecture.

### Temuan 5: Widget Test Responsive Design
- **Perintah Reproduksi / Cek:**
  - `cd 02-week-2-declarative-ui-responsive-design; flutter test`
- **Hasil:** Pengujian widget berhasil memastikan `ProfileCard` merender teks nama dan NIM dengan benar.

---

## 3. Pemeriksaan Dependency Rule
- **Aturan:** Layer `domain` tidak boleh mengimpor framework UI (`package:flutter`), database (`package:sqflite`), atau network client (`package:dio`).
- **Hasil Verifikasi:** `grep` pada seluruh folder fitur (`week5_offline_notes`, `week6_campus_notify`, dll.) menghasilkan **0 temuan** import terlarang pada folder `domain`.
- **Status:** **PATUH (Compliant)**.

---

## 4. Filter Nitpick Style / CI
- Peringatan format kode, urutan import, dan konstanta widget diserahkan sepenuhnya kepada `flutter analyze`, `dart format`, dan workflow GitHub Actions (`.github/workflows/ci.yml`). Temuan murni gaya penulisan diklasifikasikan sebagai `NITPICK` dan tidak memerlukan perubahan manual yang berisiko konflik.

---

## 5. Keputusan Final & Alasan Teknis
1. **Validasi `addNote` (`week5_offline_notes`):** Status `CONFIRMED` & diputuskan untuk diselaraskan dengan implementasi `week6_campus_notify` (menolak judul kosong/whitespace sebelum membuka database).
2. **Ketiadaan Test di `week5_offline_notes`:** Status `CONFIRMED` & diputuskan untuk melengkapi unit test repository mirip dengan `week6_campus_notify/test/note_repository_test.dart`.
3. **Style `ProfileCard` (`02-week-2-declarative-ui-responsive-design`):** Status `NITPICK` / diabaikan karena ditangani linter.
4. **Pelanggaran Dependency Rule:** Status `REJECTED` (hipotesis salah; arsitektur feature-first Clean Architecture diterapkan dengan benar).
5. **Widget Test `ProfileApp`:** Status `CONFIRMED` & diterima karena menggantikan tes bawaan counter yang sudah tidak relevan.
