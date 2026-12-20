# Week 11 - Performance Optimization

Proyek pembelajaran optimasi performa aplikasi Flutter menggunakan arsitektur feature-first Clean Architecture.

## Struktur Folder

```
11-week-11-performance-optimization/
├── lib/                   # Kode sumber utama aplikasi
│   ├── core/              # Domain layer (failures, dsb.)
│   ├── data/              # Data layer (local, repositories)
│   ├── features/          # Feature modules
│   ├── pages/             # UI halaman utama
│   └── widgets/           # Widget reusable
├── docs/                  # Dokumentasi
│   ├── ai-log.md
│   ├── performance-findings.md
│   └── performance-report.md
├── screenshots/           # Bukti visual hasil profiling
│   └── README.md
├── test/                  # Unit & Widget tests
├── README.md              # File ini
└── pubspec.yaml           # Dependencies
```

## Output Verifikasi

### `flutter analyze`
```bash
Analyzing 11-week-11-performance-optimization...

No issues found! (ran in 12.8s)
```

### `flutter test`
```bash
00:00 +15: All tests passed!
```

## Refleksi (Sudut Pandang "Saya")

### 1. Optimasi mana yang memberikan dampak terbesar dan mengapa?
Penggunaan `.select()` pada Riverpod memberikan dampak terbesar karena menghilangkan ribuan panggilan widget yang tidak perlu saat pengguna mengetik di kolom pencarian. Di perangkat berkinerja rendah seperti Samsung A20s, ini berarti perbedaan yang sangat terasa antara UI yang terasa "lancar" dan yang mengalami *lag*. `RepaintBoundary` juga penting, tetapi `.select()` yang paling signifikan pada contoh ini.

### 2. Bagaimana saya memverifikasi bahwa optimasi benar-benar bekerja (bukan placebo)?
Verifikasi dilakukan dengan dua cara:
1. Membandingkan *frame time* di DevTools Performance tab sebelum dan sesudah optimasi. Jika setelah optimasi semua frame berada di bawah 16.67ms (60fps), itu bukti nyata.
2. Mengamati perubahan FPS secara langsung lewat *Performance Overlay* di HP. Jika setelah optimasi tidak ada lag yang muncul (`Skipped frames` = 0), maka optimasi bekerja.

### 3. Trade-off apa yang saya hadapi (misalnya kompleksitas kode vs performa)?
Penggunaan `.select()` menambah sedikit kompleksitas kode dibandingkan sekadar `ref.watch(provider)` langsung, karena kita harus memikirkan mana bagian state yang benar-benar dibutuhkan. Namun, dampaknya pada performa sangat besar, sehingga trade-offnya layak diterima.

### 4. Kapan sebaiknya optimasi premature dihindari?
Optimasi premature sebaiknya dihindari bila:
- Belum ada bukti data bahwa ada bottleneck yang ada (profiling belum dilakukan).
- Kode sudah cukup bersih dan mudah dipelihara sebelum optimasi.
- Waktu pengembangan terlalu ketat dan fitur utama harus dikorak-korak dulu.

Optimasi sebaiknya dilakukan *setelah* profiling menunjukkan masalah nyata, bukan sekedar secara otomatis mengasumsikan kode "tidak efisien".

---

## Status DevTools Screenshots

| File | Status |
|------|--------|
| `screenshots/1-project-id.png` | [Sudah ada] |
| `screenshots/2-android-namespace.png` | [Sudah ada] |
| `screenshots/3-code-select.png` | [Sudah ada] |
| `screenshots/4-code-repaint.png` | [Sudah ada] |
| `screenshots/5-performance-overlay.png` | [PENDING - BELUM DI-SCREENSHOT] |
| `screenshots/6-test-success.png` | [Sudah ada] |

*[PENDING - BELUM DI-SCREENSHOT]: Masih menunggu hasil profiling di DevTools untuk mengisi data metrik.*