# 09-Week 9: AI-Assisted Development (Portfolio)

Modul portofolio ini merangkum proses pengembangan fitur pencarian (*search/filter*) pada modul `week5_offline_notes` dengan menerapkan prinsip **Feature-First Clean Architecture** (`presentation -> domain <- data`), Riverpod, dan SQLite yang dibantu oleh AI Challenge.

---

## 1. Fitur Utama & Clean Architecture
- **Pencarian Reaktif & Case-Insensitive**: Pengguna dapat mencari judul catatan secara *real-time* melalui *search field* di AppBar.
- **Domain Layer (`FilterNotesUseCase`)**: Logika filter murni terisolasi di layer domain tanpa import framework UI, Flutter, Dio, ataupun SQLite.
- **State Management (Riverpod)**: Menggabungkan `notesProvider` dan `searchQueryProvider` secara reaktif menggunakan `filteredNotesProvider`.
- **Empty State**: Menampilkan widget khusus *"Catatan tidak ditemukan."* saat query tidak cocok dengan catatan apa pun.

---

## 2. Prompt Inti AI (5 Slot)
```text
Review kode search Flutter ini sebagai senior dev. 
Konteks: feature-first (presentation->domain<-data), Riverpod, SQLite + Dio. 
Fokus: kebenaran, arsitektur, test. Abaikan style. 
Beri 3 temuan + level blocker/saran + alasan.
```

---

## 3. Hasil Verifikasi Mesin (`flutter analyze` & `flutter test`)

### A. Static Analysis
```bash
Analyzing week5_offline_notes...
No issues found! (ran in 22.7s)
```
- **Exit Code**: `0` (Bersih tanpa error maupun warning).

### B. Unit & Widget Testing
```bash
00:10 +15: All tests passed!
```
- **Exit Code**: `0` (Seluruh 15 test case termasuk *search filter unit test*, *empty state widget test*, dan repository tests berhasil).

---

## 4. Cara Menjalankan Modul
1. Buka terminal pada folder `week5_offline_notes/`:
   ```bash
   cd week5_offline_notes
   flutter pub get
   flutter test
   flutter run
   ```
2. Uji fitur pencarian dengan mengetik kata kunci pada bilah pencarian aplikasi.

---

## 5. Ringkasan Dokumen & Artefak
- **Log AI Lengkap**: `docs/ai-log.md` (berisi temuan, perbandingan usulan AI vs keputusan, refleksi sudut pandang orang pertama).
- **Screenshot Manual**: Ditempatkan di folder `screenshots/`.
