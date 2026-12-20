# Artefak AI Review & Log

Silakan merujuk ke file log utama berikut untuk rincian lengkap prompt 5 slot, tabel perbandingan terima/tolak saran AI, serta refleksi sudut pandang orang pertama:

👉 **[week5_offline_notes/docs/ai-log.md](../week5_offline_notes/docs/ai-log.md)**

---

### Ringkasan Tabel Terima / Tolak Saran AI

| No | Usulan / Temuan AI | Level | Keputusan | Alasan Teknis |
|---|---|---|---|---|
| 1 | Pindahkan logika filter ke Use Case murni | `blocker` | **Diterima** | Mencegah pelanggaran Clean Architecture di UI layer. |
| 2 | Tambahkan unit test mandiri untuk pencarian | `blocker` | **Diterima** | Memastikan kebenaran filter pada berbagai edge case. |
| 3 | Gunakan SQL `LIKE` langsung di SQLite repository | `saran` | **Ditolak** | Client-side reactive filtering via Riverpod jauh lebih responsif untuk dataset kecil tanpa I/O database berlebih. |
