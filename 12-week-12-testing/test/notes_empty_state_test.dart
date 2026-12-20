import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:week11_performance_optimization/features/notes/domain/entities/note.dart';
import 'package:week11_performance_optimization/features/notes/domain/repositories/note_repository.dart';
import 'package:week11_performance_optimization/core/failures.dart';
import 'package:week11_performance_optimization/pages/notes_page.dart';
import 'package:week11_performance_optimization/data/repositories/note_repository.dart' as data;

class MockEmptyNoteRepo implements NoteRepository {
  @override
  Future<({List<Note> notes, Failure? failure})> fetchNotes() async => (notes: <Note>[], failure: null);

  @override
  Future<({Note? note, Failure? failure})> addNote({required String title, String body = ''}) async => (note: null, failure: null);
}

void main() {
  testWidgets('Widget Test: Empty state muncul saat tidak ada catatan atau hasil pencarian kosong',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          data.notesProvider.overrideWith((ref) async => []),
        ],
        child: const MaterialApp(home: NotesPage()),
      ),
    );

    await tester.pumpAndSettle();

    // Check for the "Belum ada catatan" empty state when the list is empty
    expect(find.text('Belum ada catatan.\nTekan tombol + untuk menambahkan.'), findsOneWidget);
  });
}