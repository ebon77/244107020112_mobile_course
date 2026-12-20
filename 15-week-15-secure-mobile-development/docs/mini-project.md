# Mini Project: Secure Lab Inventory Monitoring

## 1. Aset Kritis
- **Data Inventaris:** Informasi aset lab (Hardware/Software) bersifat konfidensial untuk keamanan kampus.
- **Data Pengguna:** Informasi login admin/dosen dan riwayat akses lab.
- **Kunci Konfigurasi API:** URL API endpoint inventaris dan secret key komunikasi.

## 2. Kontrol Keamanan Wajib
- **Enkripsi Penyimpanan:** Semua token admin menggunakan `TokenStore` berbasis `flutter_secure_storage`.
- **Hardening Network:** Koneksi hanya via HTTPS dengan `network_security_config.xml` (sertifikat system + pinning aset).

## 3. Risiko yang Diterima (Accepted Risks)
- **Risiko:** *Reverse engineering* skala penuh oleh ahli keamanan (hanya dimitigasi dengan obfuscation, bukan anti-tamper hardware).
- **Justifikasi:** Trade-off biaya pengembangan vs risiko untuk aplikasi internal kampus.

## 4. Rencana Verifikasi (Sprint 1)
- Audit token storage di setiap rilis.
- Uji penetrasi mandiri pada endpoint API utama.

## 5. Refleksi
1. **Risiko yang paling berdampak:** Akses tidak sah ke data inventaris (akibat bocornya token) adalah risiko paling kritis karena bisa memicu pencurian perangkat keras lab.
2. **Kontrol gagal/belum ada:** Sertifikat Pinning saat ini masih menggunakan placeholder; ini prioritas utama untuk tahap *deployment* nyata.
3. **Hasil AI yang ditolak:** Saran AI tentang penggunaan enkripsi *custom* untuk token ditolak karena berisiko (tidak *industry-standard*) dan lebih baik menggunakan API sistem (`flutter_secure_storage`).
4. **Risiko sisa:** Risiko *Reverse Engineering* tetap ada; diterima dengan justifikasi efisiensi biaya untuk lingkungan kampus tertutup.
