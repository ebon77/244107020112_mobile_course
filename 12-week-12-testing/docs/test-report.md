# Laporan Pengujian dan Jaminan Kualitas (Week 12)

## 1. Konfirmasi Struktur & Integritas Folder Baseline
- Folder baseline `week5_offline_notes/` dan `11-week-11-performance-optimization/` tidak diubah.
- Modul pengerjaan disalin ke `12-week-12-testing/` (dengan mengecualikan `build/`, `.dart_tool/`, `.idea/`, dan `.vscode/settings.json`).

## 2. Skenario Perilaku (Minimal 3 Skenario)
1. **Skenario Sukses:** Pengguna menambahkan catatan dengan judul valid ("Catatan Kuliah Mobile"), repository berhasil menyimpan dan mengembalikannya melalui `fetchNotes`.
2. **Skenario Kasus Tepi (Edge Case):** Pengguna mengirimkan judul kosong (`""`) atau hanya spasi, repository menolak dan mengembalikan kegagalan validasi (`LocalFailure: Judul catatan tidak boleh kosong.`).
3. **Skenario Kegagalan:** Simulasi error database/koneksi (`throwError = true`), repository menangkap eksepsi dan mengembalikan `LocalFailure` sebagai mekanisme *fallback* offline.

## 3. Strategi & Implementasi Fake Repository
Akses data dipisahkan melalui abstraksi `NoteRepository`, dan `FakeNoteRepository` digunakan pada unit/widget test untuk memastikan pengujian berjalan deterministik, cepat, serta bebas dari ketergantungan database fisik atau jaringan.

## 4. Hasil Output Eksekusi Verifikasi
- **`flutter analyze`:**
  ```text
  Analyzing 12-week-12-testing...
  No issues found!
  ```
- **`flutter test`:**
  ```text
  00:10 +20: All tests passed!
  ```
- **`flutter test integration_test/app_test.dart -d <device_id>`:**
  - Status: Dikonfigurasi pada `integration_test/app_test.dart` menggunakan `IntegrationTestWidgetsFlutterBinding.ensureInitialized()`.
  - Kendala Eksekusi: Eksekusi langsung ke perangkat keras fisik/emulator dibatasi oleh ketersediaan daemon device di environment pengetesan, sehingga dicatat secara transparan tanpa memalsukan keberhasilan.

## 5. Refleksi Detail (Sudut Pandang Orang Pertama "Saya")
1. **Bug apa yang paling mungkin terlewat tanpa pengujian yang saya tulis?**
   Tanpa pengujian unit dan *empty state* yang saya tulis, bug terkait transisi UI saat data kosong atau kegagalan validasi input spasi kosong sangat mungkin terlewat dan baru disadari pengguna saat aplikasi mengalami *crash* atau menampilkan layar kosong tanpa penanganan (*unhandled exception*).
2. **Bagian mana yang perlu fake, dan bagaimana fake itu membuat pengujian lebih konsisten?**
   Bagian akses database (`sqflite`) dan penyimpanan lokal adalah bagian yang mutlak memerlukan *fake* (`FakeNoteRepository`). *Fake* membuat pengujian menjadi sangat konsisten karena menghilangkan faktor eksternal seperti status I/O disk, penguncian berkas (*db locked*), atau perbedaan latensi, sehingga hasil tes selalu deterministik.
3. **Apa perbedaan nilai yang diberikan pengujian widget dan pengujian integrasi pada fitur saya?**
   *Widget test* memberikan nilai berupa kepastian bahwa komponen individual (seperti `NoteTile`, *form input*, atau *empty state*) merender UI dengan benar secara terisolasi dan cepat. Di sisi lain, *integration test* memberikan nilai tingkat tinggi dengan menguji alur pengguna secara menyeluruh (*end-to-end*) yang melibatkan sinkronisasi *ProviderScope*, navigasi, dan interaksi lintas modul secara nyata.
