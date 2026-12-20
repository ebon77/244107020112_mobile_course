import '../../domain/entities/note.dart';

class FilterNotesUseCase {
  const FilterNotesUseCase();

  List<Note> call(List<Note> notes, String query) {
    final trimmedQuery = query.toLowerCase().trim();
    if (trimmedQuery.isEmpty) {
      return notes;
    }
    return notes
        .where((note) => note.title.toLowerCase().contains(trimmedQuery))
        .toList();
  }
}
