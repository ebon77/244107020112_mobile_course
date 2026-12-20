import 'package:flutter_test/flutter_test.dart';
import 'package:week11_performance_optimization/features/notes/domain/entities/note.dart';
import 'package:week11_performance_optimization/features/notes/domain/usecases/filter_notes.dart';

void main() {
  group('Search Filter Unit Tests (Praktikum 3 Verification)', () {
    const useCase = FilterNotesUseCase();

    test('1. Filter case-insensitive: "cat" menemukan "Catatan Kerja"', () {
      final notes = [
        Note(id: 1, title: 'Catatan Kerja', body: 'Rapat senin', updatedAt: DateTime.now()),
        Note(id: 2, title: 'Belanja', body: 'Susu', updatedAt: DateTime.now()),
      ];
      final result = useCase(notes, 'cat');
      expect(result.length, 1);
      expect(result.first.title, 'Catatan Kerja');
    });

    test('2. Query kosong mengembalikan semua catatan', () {
      final notes = [
        Note(id: 1, title: 'Catatan Pertama', body: '', updatedAt: DateTime.now()),
        Note(id: 2, title: 'Catatan Kedua', body: '', updatedAt: DateTime.now()),
      ];
      final result = useCase(notes, '');
      expect(result.length, 2);
    });

    test('3. Empty state: query tidak cocok mengembalikan list kosong', () {
      final notes = [
        Note(id: 1, title: 'Flutter', body: '', updatedAt: DateTime.now()),
      ];
      final result = useCase(notes, 'xyz');
      expect(result, isEmpty);
    });
  });
}