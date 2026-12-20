# Privacy, Data Minimization & Kepatuhan (UU PDP)

## 1. Klasifikasi Data Aplikasi
| Level | Definisi | Contoh |
|-------|----------|--------|
| Publik | Tidak sensitif, bebas dibagikan | Nama aplikasi, versi build |
| Internal | Hanya untuk tim pengembang | Stack trace error, log debugging |
| Konfidensial | Sensitif, harus dienkripsi | Token otentikasi, refresh token |
| Terbatas | Boleh hanya untuk proses logging | ID pengguna anonim, hash email |

## 2. Kepatuhan UU No. 27 Tahun 2022 (UU PDP)
- **Kepartisipaan Pengguna:** Pengguna harus diberi tahu tujuan pengumpulan data.
- **Keperluan Konsensi:** Setiap data pribadi dikumpulkan hanya dengan konsensi eksplisit.
- **Hak Akses Pengguna:** Pengguna berhak mengakses, mengoreksi, atau menghapus data pribadi mereka.
- **Minimum Retention:** Data disimpan hanya selama yang diperlukan untuk tujuan perniagaan.

## 3. Kebijakan Clipboard & FLAG_SECURE
- **Clipboard:** Tidak menyimpan data sensitif ke clipboard.
- **FLAG_SECURE:** Set `android:secure="true"` pada semua layar yang menampilkan data sensitif (kode otomatis via `ScaffoldMessenger.showSnackBar` hanya untuk publik).

## 4. Penyamaran Log
- Semua log menggunakan `kDebugMode` guard.
- String sensitif selalu `debugPrint`-kan sebagai `[REDACTED]`.
- Error stacktrace tidak mengandung token, URL API, atau payload pengguna.
```dart
if (kDebugMode) {
  debugPrint('Request payload: [REDACTED]');
}
```

## 5. Rotasi Sertifikat
- Sertifikat CA harus diganti setiap 12-24 bulan.
- Update sertifikat di folder `assets/certs/` dan ubah konfigurasi Dio.
- Proses update harus disertai pengujian kompatibilitas backward dengan versi sebelumnya.