import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/note.dart';
import '../../domain/usecases/filter_notes.dart';
import '../../../../data/repositories/note_repository.dart';

final filterNotesUseCaseProvider = Provider<FilterNotesUseCase>((ref) {
  return const FilterNotesUseCase();
});

final searchQueryProvider = NotifierProvider<SearchQueryNotifier, String>(
  SearchQueryNotifier.new,
);

class SearchQueryNotifier extends Notifier<String> {
  @override
  String build() => '';

  void setQuery(String query) {
    state = query;
  }
}

final filteredNotesProvider = Provider.autoDispose<AsyncValue<List<Note>>>((ref) {
  final notesAsync = ref.watch(notesProvider);
  final query = ref.watch(searchQueryProvider);
  final filterUseCase = ref.watch(filterNotesUseCaseProvider);

  return notesAsync.whenData((notes) => filterUseCase(notes, query));
});