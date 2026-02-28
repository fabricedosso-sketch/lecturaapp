import 'package:lectura/features/books/domain/entities/books.dart';
import 'package:lectura/features/books/domain/repositories/book_repository.dart';

class AddBook {
  final BookRepository repository;

  AddBook(this.repository);

  Future call(Book book) async {
    // On peut ajouter des règles métier ici
    // Ex : vérifier que totalPages > 0
    if (book.totalPages <= 0) {
      throw ArgumentError('Le nombre de pages doit être positif');
    }
    return await repository.addBook(book);
  }
}