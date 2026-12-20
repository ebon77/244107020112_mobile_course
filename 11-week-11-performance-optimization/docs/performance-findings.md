# Performance Findings & Analysis (Week 11)

Dokumen ini merinci identifikasi masalah performa (performance bottlenecks) yang ditemukan pada modul `11-week-11-performance-optimization` sebelum dan sesudah penerapan teknik optimasi.

---

## 1. Identitas Modul & Konteks Profiling
- **Nama Proyek:** `week11_performance_optimization`
- **Application ID:** `com.example.week11_performance_optimization`
- **Arsitektur:** Feature-first Clean Architecture (`presentation -> domain <- data`), Riverpod, SQLite, Dio.

---

## 2. Tiga Temuan Masalah Performa Utama

### Temuan 1: Rebuild Berlebih pada UI saat State Query Pencarian Berubah (`NotesPage`)
- **File/Widget:** `lib/pages/notes_page.dart` (`NotesPage`)
- **Masalah:** Sebelumnya, widget `NotesPage` memantau seluruh state pencarian menggunakan `ref.watch(searchQueryProvider)`. Setiap kali satu karakter diketikkan di kolom pencarian, seluruh hirarki widget di dalam `NotesPage` (termasuk AppBar dan struktur Scaffold secara keseluruhan) ikut mengalami *rebuild*, meskipun bagian tersebut tidak bergantung langsung pada teks query.
- **Dampak Performa:** Menyebabkan *jank* ringan pada perangkat berkinerja rendah saat pengguna mengetik dengan cepat.
- **Optimasi yang Diterapkan:** Menerapkan `ref.watch(searchQueryProvider.select((q) => q.toLowerCase().trim()))` agar *rebuild* hanya dipicu ketika nilai string yang diseleksi benar-benar berubah, dan membungkus area list dengan `RepaintBoundary`.

### Temuan 2: Tidak Adanya Key pada Elemen `ListView.builder` (`NoteTile`)
- **File/Widget:** `lib/pages/notes_page.dart` & `lib/widgets/note_tile.dart`
- **Masalah:** Daftar item catatan dirender menggunakan `ListView.builder` tanpa menyertakan `key` eksplisit (seperti `ValueKey(note.id)`) pada setiap `NoteTile`. 
- **Dampak Performa:** Ketika terjadi operasi penghapusan, penyisipan, atau pembaruan urutan data, Flutter kesulitan mengenali elemen mana yang tetap sama, sehingga memicu *re-creation* elemen secara berlebihan alih-alih *element reuse*.
- **Optimasi yang Diterapkan:** Menambahkan `key: ValueKey(note.id)` pada setiap pemanggilan `NoteTile` di dalam `ListView.builder`.

### Temuan 3: Potensi *Unnecessary Repaint* pada Layout Daftar Catatan yang Kompleks
- **File/Widget:** `lib/pages/notes_page.dart` (Body area)
- **Masalah:** Area daftar catatan (`ListView.builder`) berbagi *render tree* yang sama dengan komponen interaktif lainnya di halaman utama. Ketika terjadi *scrolling* cepat, area di luar list yang tidak berubah ikut berpotensi dirender ulang.
- **Dampak Performa:** Peningkatan penggunaan CPU pada thread UI saat *scrolling*, berisiko memunculkan *dropped frames* (frame rate turun di bawah 60fps).
- **Optimasi yang Diterapkan:** Membungkus widget `AsyncValue.when` / `ListView.builder` dengan `RepaintBoundary` untuk memisahkan lapisan *painting*.

---

## 3. Kesimpulan Temuan
Penerapan `.select()`, `ValueKey`, dan `RepaintBoundary` berhasil mengatasi titik-titik kemacetan (*bottlenecks*) utama pada *widget tree*, menjadikan interaksi pencarian dan pengguliran daftar catatan jauh lebih responsif.
