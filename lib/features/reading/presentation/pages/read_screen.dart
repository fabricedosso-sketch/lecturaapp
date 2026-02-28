import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lectura/core/theme/app_textstyles.dart';
import 'package:lectura/core/theme/app_themes.dart';
import 'package:lectura/features/books/domain/entities/books.dart';
import 'package:lectura/features/books/presentation/providers/book_provider.dart';
import 'package:lectura/features/reading/presentation/providers/reading_filter_provider.dart';
import 'package:lectura/features/reading/presentation/widgets/book_grid_card.dart';
import 'package:lectura/features/reading/presentation/widgets/genre_filter_chips.dart';
import 'package:lectura/features/reading/presentation/widgets/search_bar_widget.dart';

class ReadScreen extends ConsumerWidget {
  const ReadScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filterState = ref.watch(readFilterProvider); // ← lusFilterProvider
    final filterNotifier = ref.read(readFilterProvider.notifier);
    final booksState = ref.watch(booksProvider);

    final filteredBooks = booksState.books
        .where(
          (b) => b.status == ReadingStatus.finished,
        ) // ← finished au lieu de reading
        .where((b) {
          if (filterState.searchQuery.isEmpty) return true;
          return b.title.toLowerCase().contains(
            filterState.searchQuery.toLowerCase(),
          );
        })
        .where((b) {
          if (filterState.selectedGenre == 'Tous') return true;
          return b.genre == filterState.selectedGenre;
        })
        .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Lecture terminé', // ← titre différent
          style: AppTextStyle.withColor(AppTextStyle.h2, Colors.black),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        // Pas de bouton + ici (les livres terminés ne s'ajoutent pas directement)
      ),
      body: Column(
        children: [
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                // ★ Barre de recherche
                SearchBarWidget(onSearch: filterNotifier.setSearchQuery),

                const SizedBox(height: 12),

                GenreFilterChips(
                  selectedGenre: filterState.selectedGenre,
                  onSelected: filterNotifier.setGenre,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: booksState.isLoading
                ? const Center(
                    child: CircularProgressIndicator(
                      color: AppThemes.primaryColor,
                    ),
                  )
                : filteredBooks.isEmpty
                  ? Center(
                  child: Text(
                    filterState.searchQuery.isNotEmpty
                          ? 'Aucun résultat pour "${filterState.searchQuery}"'
                          : 'Aucun livre terminé, ajoutez un livre !',
                  ),
                )
                : GridView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 0.7,
                        ),
                    itemCount: filteredBooks.length,
                    itemBuilder: (context, index) {
                      return BookGridCard(book: filteredBooks[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
