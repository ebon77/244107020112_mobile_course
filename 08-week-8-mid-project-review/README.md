# Portofolio Review Paruh Semester (Mid Project Review) - Minggu 8

- **Nama:** Muhammad Shabran
- **NIM:** 244107020112
- **Kelas:** D4 Teknik Informatika (TI-3E) / Jurusan Teknologi Informasi Politeknik Negeri Malang
- **Repository:** `244107020112_mobile_course`

---

## 1. Status Paruh Semester & Peta Modul
Paruh pertama semester ini berfokus pada pembangunan fondasi aplikasi mobile profesional menggunakan Flutter dengan arsitektur **Feature-First Clean Architecture** (`presentation -> domain <- data`). Modul utama yang dikembangkan dan di-review meliputi:
1. `02-week-2-declarative-ui-responsive-design`: UI deklaratif dan desain responsif (ProfileCard & Dashboard).
2. `week5_offline_notes`: Manajemen catatan offline dengan SQLite (`sqflite`), sinkronisasi status `dirty`, dan entity domain murni.
3. `week6_campus_notify`: Sistem notifikasi kampus, otentikasi berbasis token, API client Dio, serta arsitektur lapis domain yang bersih.

Alur kolaborasi Git yang diterapkan menggunakan *branching strategy* terstruktur: `feature/* -> develop -> main`.

---

## 2. Stack Teknologi & Tools
- **Framework:** Flutter (v3.47.2+) / Dart
- **State Management & Architecture:** Riverpod, Clean Architecture (Feature-First)
- **Database & Network:** SQLite (`sqflite`), Dio HTTP Client
- **CI/CD:** GitHub Actions (`.github/workflows/ci.yml`)

---

## 3. Bukti Verifikasi Mesin Hijau (Green CI & Tests)

Seluruh verifikasi dijalankan langsung di lingkungan lokal dan terbukti bersih tanpa isu:

### A. Static Analysis (`flutter analyze`)
```bash
Analyzing 244107020112_mobile_course...
No issues found!
```
- **Exit Code:** `0`

### B. Unit & Widget Testing (`flutter test`)
- **Modul `week5_offline_notes`:**
  ```bash
  +5: All tests passed!
  ```
- **Modul `week6_campus_notify`:**
  ```bash
  +9: All tests passed!
  ```
- **Modul `02-week-2-declarative-ui-responsive-design`:**
  ```bash
  +1: All tests passed!
  ```
- **Exit Code:** `0`

---

## 4. Cara Menjalankan Project & Pengujian
1. Clone repository:
   ```bash
   git clone https://github.com/ebon77/244107020112_mobile_course.git
   cd 244107020112_mobile_course
   ```
2. Pilih modul yang ingin dijalankan (contoh: `week6_campus_notify`):
   ```bash
   cd week6_campus_notify
   flutter pub get
   flutter test
   flutter run
   ```
3. Jalankan analisis statis:
   ```bash
   flutter analyze
   ```
