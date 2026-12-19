# Review Checklist & Simulasi Perbaikan Pesan Commit

Dokumen ini berisi simulasi perbaikan 3 pesan commit lama dari riwayat repository agar memenuhi format *Conventional Commits* (`tipe(scope): deskripsi singkat`) serta mencantumkan perubahan, lokasi/scope, dan buktinya secara jelas.

## Perbandingan Pesan Commit (Sebelum vs Sesudah)

| Sebelum | Sesudah | Alasan Perbaikan |
| --- | --- | --- |
| `laporan dan screenshoot` | `docs(week1): tambah laporan praktikum dan screenshot hasil uji` | Pesan lama tidak menggunakan tipe konvensional (`docs`), tidak memiliki scope lokasi (`week1`), memakai kata kerja tidak jelas, serta terdapat typo (`screenshoot`). Pesan baru langsung menyatakan jenis perubahan dokumentasi, lokasinya di `week1`, dan bukti berupa screenshot hasil uji. |
| `feat:week 5 laporan dan screenshoot` | `docs(week5): tambah laporan praktikum dan screenshot verifikasi` | Pesan lama keliru memakai tipe `feat` untuk file dokumentasi, tidak memberi spasi setelah `:`, tidak memiliki scope yang terstruktur, dan kurang jelas tujuannya. Pesan baru memperbaiki tipe menjadi `docs`, menetapkan scope `week5`, serta menjelaskan isi laporan dan bukti screenshot verifikasinya. |
| `Week 7 Praktikum 2: refactor` | `refactor(notes): pisahkan layer domain dan data + lolos analyze & test` | Pesan lama menempatkan label pekan di depan tanpa format `tipe(scope): deskripsi`, tidak menyebut fitur mana yang di-refactor, dan tidak menjelaskan hasil atau buktinya. Pesan baru menggunakan format `refactor(notes)` untuk menunjuk fitur `notes`, menjelaskan pemisahan layer `domain` dan `data`, serta menyertakan bukti verifikasi (`analyze & test`). |


# Checklist Kesiapan Tengah Semester (Mid Review)

Repository: `244107020112_mobile_course`  
Branch kerja: `chore/ci-and-mid-review` (target PR: `develop`)  
Tanggal pembaruan: 19 Desember 2026

## Ringkasan Evaluasi
Fokus Mid Review bukan pada banyaknya fitur, melainkan fondasi kode, pengujian, dokumentasi, dan alur kolaborasi yang dapat dipercaya untuk paruh kedua semester.

## Item Checklist
- [ ] **Struktur feature-first terbukti**: Hasil tiga *grep* sterilitas Minggu 7 sudah diverifikasi dan tidak ada kebocoran lintas fitur/layer.
- [x] **Static analysis bersih**: `flutter analyze` di root repository selesai tanpa isu (`No issues found!`).
- [x] **Formatting terkendali**: `dart format --set-exit-if-changed` pada `02-week-2-declarative-ui-responsive-design/test/widget_test.dart` lolos (`0 changed`). Catatan: pemindaian `dart format` langsung di root sempat memicu `PathNotFoundException` pada artefak `build/` modul lama.
- [x] **Unit/widget test hijau**: `flutter test` di `02-week-2-declarative-ui-responsive-design` lulus (`+1: All tests passed!`). Catatan: `flutter test` di root gagal (`Test directory "test" not found.`) karena struktur multi-folder, sehingga CI mengarah ke subfolder proyek yang relevan.
- [ ] **PR kecil & commit jelas**: Perubahan dikelompokkan dalam scope yang ringkas (`chore/ci-and-mid-review` -> `develop`) dengan pesan commit yang deskriptif.
- [ ] **Dokumentasi & bukti visual**: `README.md` memuat cara menjalankan proyek/pengujian secara lengkap serta *screenshot* hasil verifikasi dan *Checks* GitHub Actions.
- [ ] **Tindak lanjut review**: Seluruh komentar review pada PR telah ditindaklanjuti atau didokumentasikan sebelum *squash and merge*.

## Catatan Bukti Verifikasi Lokal
- `flutter analyze` -> `No issues found!`
- `dart format --set-exit-if-changed 02-week-2-declarative-ui-responsive-design\test\widget_test.dart` -> `Formatted 1 file (0 changed)`
- `flutter test` (di `02-week-2-declarative-ui-responsive-design`) -> `All tests passed!`

