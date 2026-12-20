# Template Pull Request (PR)

Gunakan template ini saat membuka Pull Request dari branch fitur (`feature/*` atau `chore/*`) ke branch `develop`.

---

## Judul PR
`feat(modul): deskripsi singkat perubahan fungsional atau perbaikan`

## Deskripsi / Latar Belakang
Jelaskan alasan dibuatnya PR ini, masalah yang diselesaikan, atau fitur baru yang ditambahkan.

## Perubahan Utama
- Menambahkan validasi input kosong pada `NoteRepositoryImpl`.
- Memperbarui unit test repository agar tidak membuka database asli saat input tidak valid.
- Memastikan struktur `domain` bersih dari dependensi framework luar (Clean Architecture).

## Cara Pengujian (Testing Steps)
1. Jalankan `flutter pub get` pada modul terkait.
2. Jalankan pengujian otomatis: `flutter test`.
3. Jalankan analisis statis: `flutter analyze`.
4. Jalankan aplikasi via emulator dan uji interaksi antarmuka.

## Bukti Pengujian & Screenshot
- Hasil `flutter analyze`: `No issues found!`
- Hasil `flutter test`: `All tests passed!`
- Screenshot UI: Lihat folder `screenshots/` untuk referensi file gambar aktual.
