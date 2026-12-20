# Refleksi Mid-Review Paruh Semester

Berikut adalah catatan refleksi pribadi saya (Muhammad Shabran / 244107020112) setelah melalui proses audit, review kode (AI & sejawat), serta pengujian berkelanjutan di paruh pertama semester ini.

---

### 1. Beda LGTM Buta vs Approve yang Bertanggung Jawab & Risikonya bagi Tim
* **LGTM (Looks Good To Me) Buta:** Menyetujui PR atau perubahan kode secara instan hanya karena kodenya bisa dikompilasi atau lolos tanpa melihat logika di balik perubahan tersebut, struktur Clean Architecture, atau potensi efek samping (*side effects*) pada modul lain.
* **Approve yang Bertanggung Jawab:** Melakukan pemeriksaan mendalam terhadap kepatuhan aturan dependensi (`domain` tidak boleh mengimpor UI/DB/Network), memastikan adanya cakupan unit test, memeriksa penanganan *error* (gagal baca/simpan DB, token kedaluwarsa), dan memverifikasi bahwa perubahan tersebut benar-benar dapat diuji secara empiris.
* **Risiko bagi Tim:** LGTM buta sangat berbahaya karena dapat meloloskan *bug* tersembunyi, pelanggaran arsitektur yang membuat kode sulit di-maintain di masa depan, serta menurunnya kualitas software secara keseluruhan akibat hilangnya standar teknis yang ketat.

### 2. Kapan Komentar Wajib `Request Changes` vs Cukup Saran (`Suggestion`)
* **Kapan Wajib `Request Changes` (Bloker):**
  - Ada pelanggaran aturan arsitektur yang mendasar (misalnya layer `domain` mengimpor `package:sqflite` atau `package:flutter`).
  - Terjadi kegagalan pada pengujian otomatis (`flutter test` gagal) atau static analysis (`flutter analyze` melaporkan error/warning serius).
  - Ada potensi kebocoran data, celah keamanan, atau *null-safety crash* yang fatal saat aplikasi dijalankan.
* **Kapan Cukup Saran (`Suggestion` / `Nitpick`):**
  - Penamaan variabel yang kurang deskriptif tetapi tetap valid dan tidak melanggar aturan.
  - Format kode atau spasi murni yang sebenarnya dapat ditangani secara otomatis oleh `dart format` atau linter CI.
  - Optimasi mikro yang tidak berdampak langsung pada logika bisnis atau arsitektur utama.

### 3. Bagian Review AI yang Saya Tolak atau Sederhanakan dan Alasannya
* **Bagian yang Ditolak:** Pada awal analisis, terdapat saran/hipotesis dari AI yang mencurigai adanya pelanggaran aturan dependensi Clean Architecture pada layer `domain` di modul `week5_offline_notes` dan `week6_campus_notify`.
* **Alasan Penolakan:** Setelah saya lakukan verifikasi mandiri menggunakan perintah `grep` secara teliti pada direktori fitur (`domain/entities`, `domain/repositories`, `domain/usecases`), terbukti bahwa layer `domain` **100% murni Dart** dan tidak mengimpor framework Flutter, SQLite, maupun Dio. Oleh karena itu, hipotesis/saran AI tersebut saya tandai sebagai `REJECTED` (tidak valid) karena struktur kode saya sudah mematuhi Clean Architecture dengan benar.

### 4. Satu Hal Konkret yang Saya Perbaiki Setelah Review Sejawat Beserta Dampaknya
* **Perbaikan Konkret:** Menambahkan validasi input kosong/whitespace (`title.trim().isEmpty`) pada metode `addNote` di `NoteRepositoryImpl` (diadopsi dari pola penanganan error di `week6_campus_notify`) serta melengkapinya dengan unit test `note_repository_test.dart` yang memastikan validasi berjalan *sebelum* membuka database.
* **Dampak Perbaikan:** Aplikasi menjadi jauh lebih tangguh (*robust*), mencegah masuknya data catatan kosong atau hanya berisi spasi ke dalam database SQLite lokal, serta memberikan umpan balik (*failure*) yang jelas kepada pengguna tanpa memicu pengecualian database yang tidak terduga.
