
import 'package:lectura/features/books/domain/entities/books.dart';
import 'package:lectura/features/books/domain/repositories/book_repository.dart';
import 'package:lectura/features/books/data/datasources/book_local_datasource.dart';
import 'package:lectura/features/books/data/models/book_model.dart';

class BookRepositoryImpl implements BookRepository {
  final BookLocalDatasource _datasource;

  BookRepositoryImpl(this._datasource);

  @override
  Future<List<Book>> getAllBooks(int userId) async {
    final models = await _datasource.getAllBooks(userId);
    return models; // BookModel extends Book, donc c'est compatible
  }

  @override
  Future<Book?> getBookById(int bookId) async {
    return await _datasource.getBookById(bookId);
  }

  @override
  Future<int> addBook(Book book) async {
    final model = BookModel.fromEntity(book);
    return await _datasource.insertBook(model);
  }

  @override
  Future<void> updateBook(Book book) async {
    final model = BookModel.fromEntity(book);
    await _datasource.updateBook(model);
  }

  @override
  Future<void> deleteBook(int bookId) async {
    await _datasource.deleteBook(bookId);
  }
}