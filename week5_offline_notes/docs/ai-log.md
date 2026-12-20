# Catatan Debugging & Refactoring (Praktikum 3)

- **Modul:** `week5_offline_notes`
- **Tanggal:** 20 Desember 2026
- **Pengembang:** Muhammad Shabran (244107020112)

---

## 1. Akar Masalah & Bug Pemicu
* **Sebelum Refactor:** Logika pencarian (*search/filter*) judul notes diletakkan langsung di dalam UI (`NotesPage`), menyebabkan widget membengkak dan sulit diuji secara terisolasi tanpa merender komponen UI widget tree.
* **Edge Case:** Pencarian dengan spasi berlebih atau huruf kapital campuran sempat menimbulkan ketidakkonsistenan tampilan sebelum dinormalisasi dengan `.trim().toLowerCase()`.

## 2. Isolasi Layer & Pemindahan Logika
* **Domain Layer:** Dibuat use case murni `FilterNotesUseCase` pada `week5_offline_notes/lib/features/notes/domain/usecases/filter_notes.dart` (bebas dari import Flutter, Dio, dan SQLite).
* **Presentation Provider:** Dibuat `filteredNotesProvider` untuk menghubungkan state query dengan use case.
* **UI Layer (`NotesPage`):** Dipecah menjadi fungsi-fungsi kecil (di bawah 40 baris per fungsi seperti `_buildAppBar`, `_buildBody`, dan `_handleSync`) agar bersih dan hanya berfokus pada rendering UI tanpa memanggil database langsung.

## 3. Hasil Pengujian & Verifikasi
* Unit test use case (`filter_notes_usecase_test.dart`) berhasil menguji 3 skenario (case-insensitive, spasi berlebih, dan empty state) dengan hasil hijau (`All tests passed!`).
