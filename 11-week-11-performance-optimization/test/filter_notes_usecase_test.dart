import 'package:flutter_test/flutter_test.dart';
import 'package:week11_performance_optimization/features/notes/domain/entities/note.dart';
import 'package:week11_performance_optimization/features/notes/domain/usecases/filter_notes.dart';

void main() {
  group('FilterNotesUseCase Tests (Praktikum 3 Debug & Refactor)', () {
    const useCase = FilterNotesUseCase();

    test('1. Filter case-insensitive berhasil mencocokkan sebagian judul', () {
      final notes = [
        Note(id: 1, title: 'Belajar Flutter Clean Architecture', body: 'Rapat senin', updatedAt: DateTime.now()),
        Note(id: 2, title: 'Belanja Bulanan', body: 'Susu', updatedAt: DateTime.now()),
      ];

      final result = useCase(notes, 'flutter');

      expect(result.length, 1);
      expect(result.first.title, 'Belajar Flutter Clean Architecture');
    });

    test('2. Query kosong atau spasi berlebih mengembalikan seluruh catatan', () {
      final notes = [
        Note(id: 1, title: 'Catatan Pertama', body: '', updatedAt: DateTime.now()),
        Note(id: 2, title: 'Catatan Kedua', body: '', updatedAt: DateTime.now()),
      ];

      final result = useCase(notes, '   ');

      expect(result.length, 2);
    });

    test('3. Query tidak cocok mengembalikan list kosong (empty state trigger)', () {
      final notes = [
        Note(id: 1, title: 'Flutter', body: '', updatedAt: DateTime.now()),
      ];

      final result = useCase(notes, 'xyz');

      expect(result, isEmpty);
    });
  });
}