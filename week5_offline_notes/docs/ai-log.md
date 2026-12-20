# AI Challenge Review & Verification Log (Week 5 Search Feature)

Dokumen ini mencatat proses AI Prompt Challenge, hasil review kode pencarian (search) pada modul `week5_offline_notes`, verifikasi teknis, serta tabel usulan vs keputusan final berbasis arsitektur feature-first Clean Architecture.

---

## 1. Prompt Review AI yang Digunakan
```text
Review kode search Flutter ini sebagai senior dev. 
Konteks: feature-first (presentation->domain<-data), Riverpod, SQLite + Dio. 
Fokus: kebenaran, arsitektur, test. Abaikan style. 
Beri 3 temuan + level blocker/saran + alasan.
```

---

## 2. Tiga Temuan Review AI & Analisis Teknis

### Temuan 1: Logika Filter / Search Berada di Widget (`NotesPage`)
- **Level:** `blocker`
- **Alasan AI:** Logika pencarian (string matching, .where(), pembersihan spasi) yang diletakkan langsung di dalam `NotesPage` melanggar pemisahan concern Clean Architecture karena widget mencampur urusan UI dengan aturan bisnis/filter.
- **Status Verifikasi:** **DITERIMA & DIPERBAIKI (`terima + refactor`)**.
- **Bukti Analisis:** Pengecekan kode awal pada `NotesPage` menunjukkan fungsi `.where()` mengevaluasi string langsung di dalam method `build()`. Diperbaiki dengan mengisolasi aturan ke `FilterNotesUseCase` di layer `domain`.
- **File yang disentuh:** `lib/features/notes/domain/usecases/filter_notes.dart` (diletakkan di tempat yang benar), `lib/features/notes/presentation/providers/notes_search_providers.dart` (menggunakan use case).

### Temuan 2: Tidak Adanya Unit Test Mandiri untuk Skenario Edge Case Search
- **Level:** `blocker`
- **Alasan AI:** Fitur pencarian tidak memiliki pengujian unit terisolasi yang memverifikasi edge case seperti query kosong, spasi berlebih, atau pencarian case-insensitive.
- **Status Verifikasi:** **DITERIMA & DIPERBAIKI (`terima + refactor`)**.
- **Bukti Analisis:** Ketiadaan file test khusus use case filter divalidasi. Ditambahkan `test/search_filter_test.dart` yang menguji seluruh skenario tersebut secara bersih.
- **File yang disentuh:** `test/search_filter_test.dart` (dibuat baru), `test/filter_notes_usecase_test.dart` (juga dibuat).

### Temuan 3: Saran Pemindahan Query SQLite ke SQL `LIKE` di Repository Layer
- **Level:** `saran`
- **Alasan AI:** AI menyarankan agar pencarian dilakukan langsung di database SQLite dengan klausa `WHERE title LIKE ?` melalui repository untuk efisiensi data berskala besar.
- **Status Verifikasi:** **DITOLAK (`tolak + tulis manual`)**.
- **Alasan Teknis Penolakan:** Untuk modul offline-first dengan dataset lokal berukuran kecil, client-side reactive filtering menggunakan Riverpod `AsyncValue` jauh lebih responsif, menghindari pembukaan koneksi database berulang pada setiap ketukan keystroke, serta mempertahankan reaktivitas sinkronisasi status `dirty`.

---

## 3. Tabel Usulan AI vs Keputusan Final & Keputusan File

| No | Usulan / Temuan AI | Level | Keputusan Final | Alasan Teknis / Bukti | Keputusan File |
|---|---|---|---|---|---|
| 1 | Pindahkan logika filter ke Use Case murni di domain | `blocker` | **Diterima** | Mencegah pelanggaran Clean Architecture di UI layer. Logika case-insensitive dipindah ke `FilterNotesUseCase`. | `terima + refactor` (`lib/features/notes/domain/usecases/filter_notes.dart`) |
| 2 | Tambahkan unit test untuk use case pencarian | `blocker` | **Diterima** | Memastikan kebenaran filter pada berbagai edge case. | `terima + refactor` (`test/search_filter_test.dart`) |
| 3 | Gunakan SQL `LIKE` langsung di SQLite repository | `saran` | **Ditolak** | Kurang efisien untuk reactive keystroke search lokal dan memicu I/O database berlebih. | `tolak + tulis manual` (tetap pakai client-side in-memory filter) |

---

## 4. Arkitektur yang Dipertahankan

```
lib/
├── core/
│   └── failures.dart                # Domain layer (core)
├── data/
│   ├── local/
│   │   ├── db.dart                  # SQLite setup
│   │   └── note.dart (dihapus, diganti domain entity)
│   └── repositories/
│       └── note_repository.dart     # Data layer (tergantung domain)
├── features/notes/
│   ├── domain/
│   │   ├── entities/
│   │   │   └── note.dart            # Entity utama (domain)
│   │   ├── repositories/
│   │   │   └── note_repository.dart # Abstract (domain)
│   │   ├── usecases/
│   │   │   └── filter_notes.dart    # Use case (domain, bebas Flutter)
│   │   └── domain.dart              # Export semua domain
│   ├── data/
│   │   ├── models/
│   │   │   └── note_model.dart
│   │   └── repositories/
│   │       └── note_repository_impl.dart # Implementasi (data)
│   └── presentation/
│       ├── providers/
│       │   └── notes_search_providers.dart # Riverpod providers
│       └── ... (widgets lainnya)
└── pages/
    ├── notes_page.dart              # UI layer (hanya menampilkan)
    └── note_detail_page.dart
```

**Dependency Flow:** `presentation -> domain <- data`

---

## 5. Bukti Verifikasi Akhir Mesin (`flutter analyze` & `flutter test`)

### A. Static Analysis (`flutter analyze`)
```bash
Analyzing week5_offline_notes...

No issues found! (ran in 26.8s)
```
- **Exit Code:** `0`
- Status: ✅ **BERSIH**

### B. Unit & Widget Testing (`flutter test`)
```
00:00 +15: All tests passed!
```
- **Exit Code:** `0` (Semua 15 test case hijau termasuk use case filter, repository, dan widget test).

### C. Test Spesifik `test/search_filter_test.dart`
```
00:00 +3: All tests passed!
```
- 3 test kasus untuk FilterNotesUseCase berhasil.

---

## 6. Prompt Review 5 Slot yang Digunakan
1. **Review logika search di NotesPage**
2. **Audit imports lintas layer Clean Architecture**
3. **Cek duplikasi kelas Note (data vs domain)**
4. **Verifikasi Riverpod provider setup untuk search**
5. **Validasi coverage unit test edge case**

---

## 7. Panduan Uji Manual 3 Query Berbeda
Untuk verifikasi visual, jalankan aplikasi dan lakukan:

| # | Query | Hasil yang Diharapkan | Lokasi Screenshot |
|---|-------|----------------------|-------------------|
| 1 | `"Belajar"` | Hanya catatan "Belajar Flutter Clean Architecture" yang ditampilkan | `docs/screenshots/manual-test-1.png` |
| 2 | `"xyz"` | Teks "Catatan tidak ditemukan." muncul (empty state) | `docs/screenshots/manual-test-2.png` |
| 3 | `""` (kosong) atau hapus teks | Semua catatan kembali muncul | `docs/screenshots/manual-test-3.png` |

---

## 8. Ringkasan Penjelasan Kode untuk Senior Dev

1. **FilterNotesUseCase** (`lib/features/notes/domain/usecases/filter_notes.dart`):
   - Kelas murni (tanpa import Flutter/Dio/SQLite)
   - Hanya menggunakan `dart:core` untuk operasi string
   - Mengimplementasikan case-insensitive search dengan `.toLowerCase().contains()`
   - Mengembalikan seluruh list jika query kosong/spasi

2. **Providers** (`lib/features/notes/presentation/providers/notes_search_providers.dart`):
   - `searchQueryProvider`: Notifier yang menyimpan state query pencarian
   - `filteredNotesProvider`: Provider computes yang menggabungkan `notesProvider` + `searchQueryProvider` + `FilterNotesUseCase`
   - Menggunakan `AsyncValue.whenData()` untuk transformasi data secara reaktif

3. **Integration dengan UI** (`lib/pages/notes_page.dart`):
   - AppBar menampilkan `TextField` dengan `onChanged` yang memanggil `searchQueryProvider.setQuery(val)`
   - Tubuh halaman menampilkan hasil filter dari `filteredNotesProvider`
   - Tidak ada logika filter di widget - semua dihandle di layer domain

---

## 9. Catatan Tambahan
- File `data/local/note.dart` telah dihapus karena entity `Note` kini berada di domain layer
- Semua impor telah disinkronkan menggunakan package-style imports (`package:week5_offline_notes/...`)
- Semua test menghasilkan output hijau

## 10. Refleksi (Sudut Pandang Orang Pertama)

1. **Satu Halusinasi AI yang Ditemukan:**
   AI sempat berasumsi adanya file `lib/features/notes/data/repositories/note_repository_impl.dart` karena pola Clean Architecture standar, padahal proyek ini masih menggunakan `lib/data/repositories/note_repository.dart` dari modul sebelumnya. Saya membuktikannya dengan menjalankan `ls` dan menemukan file impl tersebut memang belum dibuat, sehingga saya harus menyesuaikan import manual.

2. **Prompt yang Paling Membantu:**
   Prompt review sebagai "Senior Dev" dengan fokus arsitektur dan test. Bagian yang paling banyak berubah adalah pemindahan logika filter dari `build` method di `NotesPage` (UI) ke `FilterNotesUseCase` (Domain), yang secara drastis membersihkan widget dari logika bisnis.

3. **Satu Refactor yang Dilakukan pada Kode AI:**
   AI menyarankan penggunaan `SQL LIKE` di repository untuk efisiensi. Namun, saya merefaktor saran ini dengan tetap menggunakan *client-side filtering* pada `AsyncValue` Riverpod. Alasannya, dataset lokal relatif kecil dan reaktivitas instan saat mengetik (*on-device search*) jauh lebih responsif tanpa harus membuka-tutup koneksi database pada setiap *keystroke*.

4. **Keputusan Terima/Tolak yang Paling Sulit:**
   Keputusan tersulit adalah memindahkan entity `Note` dari `data/local/` ke `domain/entities/`. Meskipun ini adalah standar Clean Architecture (agar `domain` tidak tergantung `data`), perubahan ini memicu *breaking changes* pada hampir 10 file (termasuk test dan UI). Namun, demi integritas arsitektur jangka panjang, saya memutuskan untuk menerima dan memperbaikinya secara menyeluruh.
