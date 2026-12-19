# Review Checklist & Simulasi Perbaikan Pesan Commit

Dokumen ini berisi simulasi perbaikan 3 pesan commit lama dari riwayat repository agar memenuhi format *Conventional Commits* (`tipe(scope): deskripsi singkat`) serta mencantumkan perubahan, lokasi/scope, dan buktinya secara jelas.

## Perbandingan Pesan Commit (Sebelum vs Sesudah)

| Sebelum | Sesudah | Alasan Perbaikan |
| --- | --- | --- |
| `laporan dan screenshoot` | `docs(week1): tambah laporan praktikum dan screenshot hasil uji` | Pesan lama tidak menggunakan tipe konvensional (`docs`), tidak memiliki scope lokasi (`week1`), memakai kata kerja tidak jelas, serta terdapat typo (`screenshoot`). Pesan baru langsung menyatakan jenis perubahan dokumentasi, lokasinya di `week1`, dan bukti berupa screenshot hasil uji. |
| `feat:week 5 laporan dan screenshoot` | `docs(week5): tambah laporan praktikum dan screenshot verifikasi` | Pesan lama keliru memakai tipe `feat` untuk file dokumentasi, tidak memberi spasi setelah `:`, tidak memiliki scope yang terstruktur, dan kurang jelas tujuannya. Pesan baru memperbaiki tipe menjadi `docs`, menetapkan scope `week5`, serta menjelaskan isi laporan dan bukti screenshot verifikasinya. |
| `Week 7 Praktikum 2: refactor` | `refactor(notes): pisahkan layer domain dan data + lolos analyze & test` | Pesan lama menempatkan label pekan di depan tanpa format `tipe(scope): deskripsi`, tidak menyebut fitur mana yang di-refactor, dan tidak menjelaskan hasil atau buktinya. Pesan baru menggunakan format `refactor(notes)` untuk menunjuk fitur `notes`, menjelaskan pemisahan layer `domain` dan `data`, serta menyertakan bukti verifikasi (`analyze & test`). |
