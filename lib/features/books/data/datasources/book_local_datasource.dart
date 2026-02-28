
import 'package:lectura/core/constants/app_constants.dart';
import 'package:lectura/features/books/domain/entities/books.dart';
import 'package:sqflite/sqflite.dart';
import 'package:lectura/shared/database/database_helper.dart';
import 'package:lectura/features/books/data/models/book_model.dart';


abstract class BookLocalDatasource {
  Future<List<Book>> getAllBooks(int userId);
  Future<Book?> getBookById(int bookId);
  Future<int> insertBook(BookModel book);
  Future<void> updateBook(BookModel book);
  Future<void> deleteBook(int bookId);
}

class BookLocalDatasourceImpl implements BookLocalDatasource {
  final DatabaseHelper _dbHelper;

  BookLocalDatasourceImpl(this._dbHelper);

  @override
  Future<List<Book>> getAllBooks(int userId) async {
    final db = await _dbHelper.database;
    final maps = await db.query(
      AppConstants.tableBooks, 
      where: 'user_id = ?',
      whereArgs: [userId],
      orderBy: 'created_at DESC',
    );
    return maps.map((map) => BookModel.fromMap(map)).toList();
  }

  @override
  Future<Book?>  getBookById(int bookId) async {
    final db = await _dbHelper.database;
    final maps = await db.query(
      AppConstants.tableBooks,
      where: 'id = ?',
      whereArgs: [bookId],
      limit: 1,
    );
    if (maps.isEmpty) return null;
    return BookModel.fromMap(maps.first);
  }

  @override
  Future<int> insertBook(BookModel book) async {
    final db = await _dbHelper.database;
    return await db.insert(
      AppConstants.tableBooks,
      book.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<void> updateBook(BookModel book) async {
    final db = await _dbHelper.database;
    await db.update(
      AppConstants.tableBooks,
      book.toMap(),
      where: 'id = ?',
      whereArgs: [book.id],
    );
  }

  @override
  Future<void> deleteBook(int bookId) async {
    final db = await _dbHelper.database;
    await db.delete(
      AppConstants.tableBooks,
      where: 'id = ?',
      whereArgs: [bookId],
    );
  }
}