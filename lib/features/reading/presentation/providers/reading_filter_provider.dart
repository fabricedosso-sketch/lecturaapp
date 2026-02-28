import 'package:flutter_riverpod/flutter_riverpod.dart';

const List<String> bookGenres = [
  'Tous', 
  'Croissance', 
  'Business', 
  'Fiction',
  'Société', 
  'Académique', 
];

class ReadingFilterState {
  final String searchQuery;
  final String selectedGenre;

  const ReadingFilterState({
    this.searchQuery = '',
    this.selectedGenre = 'Tous',
  });

  ReadingFilterState copyWith({String? searchQuery, String? selectedGenre}) {
    return ReadingFilterState(
      searchQuery: searchQuery ?? this.searchQuery,
      selectedGenre: selectedGenre ?? this.selectedGenre,
    );
  }
}

class ReadingFilterNotifier extends Notifier<ReadingFilterState> {
  @override
  ReadingFilterState build() => const ReadingFilterState();

  void setSearchQuery(String v) => state = state.copyWith(searchQuery: v);
  void setGenre(String v) => state = state.copyWith(selectedGenre: v);
  void reset() => state = const ReadingFilterState();
}

// Un provider par onglet — états totalement indépendants
final onReadFilterProvider =
    NotifierProvider<ReadingFilterNotifier, ReadingFilterState>(
        () => ReadingFilterNotifier());

final readFilterProvider =
    NotifierProvider<ReadingFilterNotifier, ReadingFilterState>(
        () => ReadingFilterNotifier());