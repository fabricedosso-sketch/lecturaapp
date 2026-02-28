import 'package:lectura/features/books/domain/entities/books.dart';

abstract class BookRepository {
  Future<List<Book>> getAllBooks(int userId);
  Future<Book?> getBookById(int bookId);
  Future<int> addBook(Book book);
  Future<void> updateBook(Book book);
  Future<void> deleteBook(int bookId);
}

