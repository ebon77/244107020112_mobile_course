import 'package:flutter_test/flutter_test.dart';
import 'package:week6_campus_notify/core/failures.dart';
import 'package:week6_campus_notify/features/notes/data/repositories/note_repository_impl.dart';

void main() {
  final cases = [
    (label: 'judul kosong', title: ''),
    (label: 'judul hanya spasi', title: '   '),
    (label: 'judul hanya whitespace', title: ' \n\t '),
  ];

  for (final testCase in cases) {
    test('addNote menolak ${testCase.label} tanpa membuka database', () async {
      var openDbCalled = false;
      final repo = NoteRepositoryImpl(
        openDb: () async {
          openDbCalled = true;
          throw StateError('Database tidak seharusnya dibuka');
        },
      );

      final result = await repo.addNote(title: testCase.title);

      expect(openDbCalled, isFalse);
      expect(result.note, isNull);
      expect(result.failure, isA<LocalFailure>());
    });
  }
}
