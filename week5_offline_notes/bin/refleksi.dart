#!/usr/bin/env dart
void main() {
  print('============================================================');
  print('        JAWABAN REFLEKSI AI-ASSISTED DEVELOPMENT (WEEK 9)     ');
  print('============================================================\n');

  print('1. Satu halusinasi AI apa yang Anda temukan dan bagaimana membuktikannya?');
  print('   - Halusinasi: AI berasumsi struktur direktori mencakup file impl spesifik');
  print('     seperti `note_repository_impl.dart` berdasarkan boilerplate standar.');
  print('   - Pembuktian: Dicek via terminal dengan `ls lib/data/repositories/`,');
  print('     ternyata file tersebut tidak ada karena proyek menggunakan kelas tunggal');
  print('     `note_repository.dart`.\n');

  print('2. Prompt mana yang paling membantu dan apa yang Anda ubah?');
  print('   - Prompt: "Review kode search Flutter ini sebagai senior dev. Konteks:');
  print('     feature-first (presentation->domain<-data), Riverpod, SQLite + Dio."');
  print('   - Perubahan: Memindahkan logika filter string `.where()` yang awalnya');
  print('     berada di dalam `build` method widget `NotesPage` ke `FilterNotesUseCase`');
  print('     di layer domain agar sesuai prinsip Clean Architecture.\n');

  print('3. Satu refactor apa yang Anda lakukan pada kode AI?');
  print('   - Refactor: AI menyarankan pemindahan query pencarian langsung ke SQLite');
  print('     menggunakan `WHERE title LIKE ?`. Saya merefaktornya dengan menolak saran');
  print('     tersebut dan tetap memakai *client-side reactive filtering* via Riverpod');
  print('     `AsyncValue` agar pencarian saat mengetik (*keystroke*) instan dan');
  print('     menghindari I/O database berlebih pada dataset lokal yang kecil.\n');

  print('4. Keputusan terima/tolak mana yang paling sulit?');
  print('   - Keputusan: Menerima saran untuk memindahkan entity `Note` dari folder');
  print('     `data/local/` ke `domain/entities/`.');
  print('   - Alasan Sulit: Memaksa refactoring dan pembaruan import di lebih dari');
  print('     10 file (termasuk test dan UI), namun krusial demi menjaga aturan');
  print('     ketergantungan Clean Architecture (`presentation -> domain <- data`).');
  print('============================================================\n');
}
