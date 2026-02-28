import 'package:lectura/features/books/domain/entities/books.dart';
import 'package:lectura/features/books/domain/repositories/book_repository.dart';

class UpdateReadingProgress {
  final BookRepository repository;

  UpdateReadingProgress(this.repository);

  Future call({
    required Book book, 
    required int newPage
  }) async {
    if (newPage < 0 || newPage > book.totalPages) {
      throw ArgumentError('Page invalide');
    }

    ReadingStatus newStatus = book.status;
    DateTime? finishDate = book.finishDate;

    // Logique automatique : marquer comme terminé si on atteint la dernière page
    if (newPage == book.totalPages) {
      newStatus = ReadingStatus.finished;
      finishDate = DateTime.now();
    } else if (newPage > 0 && book.status == ReadingStatus.reading) {
      newStatus = ReadingStatus.reading;
    }

    final updatedBook = book.copyWith(
      currentPage: newPage,
      status: newStatus,
      finishDate: finishDate,
    );

    await repository.updateBook(updatedBook);
  }
}