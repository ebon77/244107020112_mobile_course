import 'package:flutter_test/flutter_test.dart';
import 'package:week11_performance_optimization/core/failures.dart';
import 'package:week11_performance_optimization/features/notes/domain/entities/note.dart';
import 'package:week11_performance_optimization/features/notes/domain/repositories/note_repository.dart';

class FakeNoteRepository implements NoteRepository {
  final List<Note> _notes = [];
  bool shouldFail = false;

  @override
  Future<({List<Note> notes, Failure? failure})> fetchNotes() async {
    if (shouldFail) {
      return (notes: <Note>[], failure: const LocalFailure('Database error'));
    }
    return (notes: _notes, failure: null);
  }

  @override
  Future<({Note? note, Failure? failure})> addNote({required String title, String body = ''}) async {
    if (shouldFail) {
      return (note: null, failure: const LocalFailure('Save failed'));
    }
    if (title.isEmpty) {
      return (note: null, failure: const LocalFailure('Judul kosong'));
    }
    final note = Note(id: DateTime.now().millisecondsSinceEpoch, title: title, body: body, updatedAt: DateTime.now(), dirty: false);
    _notes.add(note);
    return (note: note, failure: null);
  }
}

void main() {
  group('FakeNoteRepository Tests', () {
    late FakeNoteRepository repository;

    setUp(() {
      repository = FakeNoteRepository();
    });

    test('fetchNotes should return empty list initially', () async {
      final result = await repository.fetchNotes();
      expect(result.notes, isEmpty);
      expect(result.failure, isNull);
    });

    test('addNote should add a note successfully', () async {
      final result = await repository.addNote(title: 'Test Note');
      expect(result.note, isNotNull);
      expect(result.note!.title, 'Test Note');
      
      final fetchResult = await repository.fetchNotes();
      expect(fetchResult.notes.length, 1);
    });

    test('addNote should return failure for empty title', () async {
      final result = await repository.addNote(title: '');
      expect(result.note, isNull);
      expect(result.failure, isNotNull);
    });

    test('fetchNotes should return failure when flag is set', () async {
      repository.shouldFail = true;
      final result = await repository.fetchNotes();
      expect(result.failure, isNotNull);
    });
  });
}
