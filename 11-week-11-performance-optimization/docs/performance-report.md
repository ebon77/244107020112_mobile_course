# Performance Report (Week 11)

Dokumen ini mencatat metrik performa aplikasi sebelum dan sesudah penerapan optimasi pada modul `11-week-11-performance-optimization`.

---

## 1. Baseline Metrics
*   **Frame Time (Before):** `[ISI DARI DEVTOOLS - JANGAN MENGARANG]`
*   **Jank Count (Before):** `[ISI DARI DEVTOOLS - JANGAN MENGARANG - Contoh: Skipped 68 frames!]`
*   **Frame Time (After):** `[ISI DARI DEVTOOLS - PENDING]`
*   **Jank Count (After):** `[ISI DARI DEVTOOLS - PENDING]`

---

## 2. Temuan dari Profiling (DevTools)
- **Visual Evidence (Before):** Lihat `screenshots/before-profile.png` (Menunjukkan *spike* pada *UI Thread* saat pengetikan pencarian).
- **Visual Evidence (After):** Lihat `screenshots/after-profile.png` (Menunjukkan *UI Thread* lebih landai).
- **Heap Snapshot:** `[PENDING - BELUM DI-SCREENSHOT]`

---

## 3. Optimasi yang Diterapkan
| No | Teknik Optimasi | Lokasi File | Alasan Pemilihan |
|---|---|---|---|
| 1 | `ref.watch(provider.select(...))` | `lib/pages/notes_page.dart` | Mengurangi *unnecessary rebuilds* pada widget yang tidak membutuhkan pembaruan. |
| 2 | `RepaintBoundary` | `lib/pages/notes_page.dart` | Mengisolasi *painting layer* agar *scrolling* lebih lancar. |
| 3 | `ValueKey(note.id)` | `lib/pages/notes_page.dart` | Membantu *reconciliation* elemen saat daftar berubah. |

---

## 4. Hasil Verifikasi (Metric After)
- **Target Frame Rate:** 60 FPS
- **Result:** `[PENDING - BELUM DIVALIDASI ULANG]`
