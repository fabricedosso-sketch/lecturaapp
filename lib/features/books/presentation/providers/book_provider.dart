
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lectura/features/books/data/datasources/book_local_datasource.dart';
import 'package:lectura/features/books/data/repositories/book_repository_impl.dart';
import 'package:lectura/features/books/domain/entities/books.dart';
//import 'package:lectura/features/books/domain/repositories/book_repository.dart';
import 'package:lectura/features/books/domain/usecases/add_book.dart';
import 'package:lectura/features/books/domain/usecases/update_reading_progress.dart';
import 'package:lectura/shared/database/database_helper.dart';


// --- Providers d'infrastructure ---

// Le DatabaseHelper (singleton, partagé)
final databaseHelperProvider = Provider((ref) {
  return DatabaseHelper();
});

// Le DataSource
final bookDatasourceProvider = Provider((ref) {
  final dbHelper = ref.watch(databaseHelperProvider);
  return BookLocalDatasourceImpl(dbHelper);
});

// Le Repository
final bookRepositoryProvider = Provider((ref) {
  final datasource = ref.watch(bookDatasourceProvider);
  return BookRepositoryImpl(datasource);
});

// Les UseCases
final addBookUseCaseProvider = Provider((ref) {
  return AddBook(ref.watch(bookRepositoryProvider));
});

final updateProgressUseCaseProvider = Provider((ref) {
  return UpdateReadingProgress(ref.watch(bookRepositoryProvider));
});


// État de la liste de livres
class BooksState {
  final List<Book> books;
  final bool isLoading;
  final String? errorMessage;

  const BooksState({
    this.books = const [],
    this.isLoading = false,
    this.errorMessage,
  });

  BooksState copyWith({
    List<Book>? books,
    bool? isLoading,
    String? errorMessage,
  }) {
    return BooksState(
      books: books ?? this.books,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}

// Le Notifier (gère les actions et l'état)
class BooksNotifier extends Notifier<BooksState> {
  @override
  BooksState build() {
    return const BooksState();
  }

  // Charger tous les livres d'un utilisateur
  Future loadBooks(int userId) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final repo = ref.read(bookRepositoryProvider);
      final books = await repo.getAllBooks(userId);
      state = state.copyWith(books: books, isLoading: false);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Impossible de charger les livres: $e',
      );
    }
  }

  // Ajouter un livre
  Future addBook(Book book) async {
    try {
      final useCase = ref.read(addBookUseCaseProvider);
      await useCase(book);
      // Recharger la liste après ajout
      await loadBooks(book.userId);
    } catch (e) {
      state = state.copyWith(errorMessage: 'Erreur lors de l\'ajout: $e');
    }
  }

  // Mettre à jour la progression
  Future updateProgress(Book book, int newPage) async {
    try {
      final useCase = ref.read(updateProgressUseCaseProvider);
      await useCase(book: book, newPage: newPage);
      await loadBooks(book.userId);
    } catch (e) {
      state = state.copyWith(errorMessage: 'Erreur: $e');
    }
  }
}

// Le provider final qu'on utilise dans les widgets
final booksProvider = NotifierProvider(() {
  return BooksNotifier();
});