import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:week11_performance_optimization/features/notes/domain/entities/note.dart';
import 'package:week11_performance_optimization/data/repositories/note_repository.dart';
import 'package:week11_performance_optimization/pages/notes_page.dart';

class MockNoteRepository implements NoteRepository {
  MockNoteRepository(this.mockNotes);
  final List<Note> mockNotes;

  @override
  Future<List<Note>> fetchNotes() async => mockNotes;

  @override
  Future<Note?> getNoteById(int id) async => null;

  @override
  Future<Note> addNote({required String title, String body = ''}) async {
    return Note(id: 1, title: title, body: body, updatedAt: DateTime.now());
  }

  @override
  Future<void> updateNote(Note note) async {}

  @override
  Future<void> deleteNote(int id) async {}

  @override
  Future<int> countDirty() async => 0;

  @override
  Future<void> markAllSynced() async {}
}

void main() {
  testWidgets('1. Filter case-insensitive query "cat" finds "Catatan Kerja"',
      (WidgetTester tester) async {
    final sampleNotes = [
      Note(id: 1, title: 'Catatan Kerja', body: 'Rapat senin', updatedAt: DateTime.now()),
      Note(id: 2, title: 'Belanja', body: 'Susu', updatedAt: DateTime.now()),
    ];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          noteRepositoryProvider.overrideWithValue(MockNoteRepository(sampleNotes)),
          notesProvider.overrideWith((ref) async => sampleNotes),
        ],
        child: const MaterialApp(home: NotesPage()),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Catatan Kerja'), findsOneWidget);
    expect(find.text('Belanja'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'cat');
    await tester.pumpAndSettle();

    expect(find.text('Catatan Kerja'), findsOneWidget);
    expect(find.text('Belanja'), findsNothing);
  });

  testWidgets('2. Query kosong menampilkan semua catatan',
      (WidgetTester tester) async {
    final sampleNotes = [
      Note(id: 1, title: 'Catatan Pertama', body: '', updatedAt: DateTime.now()),
      Note(id: 2, title: 'Catatan Kedua', body: '', updatedAt: DateTime.now()),
    ];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          noteRepositoryProvider.overrideWithValue(MockNoteRepository(sampleNotes)),
          notesProvider.overrideWith((ref) async => sampleNotes),
        ],
        child: const MaterialApp(home: NotesPage()),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Catatan Pertama'), findsOneWidget);
    expect(find.text('Catatan Kedua'), findsOneWidget);
  });

  testWidgets('3. Empty state "Catatan tidak ditemukan." muncul saat filter kosong',
      (WidgetTester tester) async {
    final sampleNotes = [
      Note(id: 1, title: 'Flutter', body: '', updatedAt: DateTime.now()),
    ];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          noteRepositoryProvider.overrideWithValue(MockNoteRepository(sampleNotes)),
          notesProvider.overrideWith((ref) async => sampleNotes),
        ],
        child: const MaterialApp(home: NotesPage()),
      ),
    );

    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'xyz');
    await tester.pumpAndSettle();

    expect(find.text('Catatan tidak ditemukan.'), findsOneWidget);
    expect(find.text('Flutter'), findsNothing);
  });
}
