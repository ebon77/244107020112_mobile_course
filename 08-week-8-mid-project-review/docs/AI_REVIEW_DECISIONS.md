# Dokumentasi Prompt AI, Usulan, & Keputusan Final

Dokumen ini merekam interaksi dan saran dari AI Reviewer serta keputusan teknis final yang diambil oleh saya (Muhammad Shabran / 244107020112).

---

## Ringkasan Tabel Usulan AI vs Keputusan Final

| No | Area / Topik Review | Usulan / Temuan AI | Status Verifikasi | Keputusan Final & Alasan Teknis |
|---|---|---|---|---|
| 1 | Validasi `addNote` (`week5_offline_notes`) | Tambahkan validasi judul kosong/whitespace sebelum operasi database | `CONFIRMED` | **DITERIMA**. Menerapkan pemeriksaan `title.trim().isEmpty` pada `NoteRepositoryImpl` agar konsisten dengan `week6_campus_notify` dan mencegah data sampah tersimpan di SQLite. |
| 2 | Kepatuhan Dependency Rule (`domain` layer) | Periksa apakah layer `domain` melanggar aturan Clean Architecture dengan mengimpor Flutter/Dio/SQLite | `REJECTED` (Hipotesis) | **DITOLAK**. Verifikasi empiris menggunakan `grep` membuktikan layer `domain` bersih dari dependensi luar dan murni menggunakan Dart. |
| 3 | Linter & Style pada `ProfileCard` | Perbaiki peringatan konstruktor konstan (`prefer_const_constructors`) | `NITPICK` | **DIABAIKAN**. Diserahkan sepenuhnya kepada `dart format` dan linter otomatis di CI. |
| 4 | Ketiadaan Unit Test pada Repository | Tambahkan unit test untuk memastikan penolakan input kosong tanpa side-effect DB | `CONFIRMED` | **DITERIMA**. Mengadopsi pengujian otomatis repository mirip dengan `week6_campus_notify/test/note_repository_test.dart`. |
| 5 | Widget Test Responsive Design | Ganti widget test bawaan counter template Flutter dengan tes custom `ProfileApp` | `CONFIRMED` | **DITERIMA**. Memastikan `ProfileCard`, nama, dan NIM teruji dengan benar pada widget testing. |
