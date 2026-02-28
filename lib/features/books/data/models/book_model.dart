
import 'package:lectura/features/books/domain/entities/books.dart';


class BookModel extends Book {
  const BookModel({
    super.id,
    required super.userId,
    required super.title,
    required super.author,
    super.coverImagePath,
    required super.totalPages,
    super.currentPage,
    super.status,
    required super.genre,
    super.startDate,
    super.finishDate,
    super.notes,
    required super.createdAt,
  });

  // Depuis la DB (Map → Objet)
  factory BookModel.fromMap(Map map) {
    return BookModel(
      id: map['id'] as int?,
      userId: map['user_id'] as int,
      title: map['title'] as String,
      author: map['author'] as String,
      coverImagePath: map['cover_image_path'] as String?,
      totalPages: map['total_pages'] as int,
      currentPage: map['current_page'] as int? ?? 0,
      status: ReadingStatus.values.firstWhere(
        (e) => e.name == (map['status'] as String),
        orElse: () => ReadingStatus.reading,
      ),
      genre: map['genre'] as String,
      startDate: map['start_date'] != null 
        ? DateTime.parse(map['start_date'] as String) 
        : null,
      finishDate: map['finish_date'] != null 
        ? DateTime.parse(map['finish_date'] as String) 
        : null,
      notes: map['notes'] as String?,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }

  // Vers la DB (Objet → Map)
  Map toMap() {
    return {
      if (id != null) 'id': id,
      'user_id': userId,
      'title': title,
      'author': author,
      'cover_image_path': coverImagePath,
      'total_pages': totalPages,
      'current_page': currentPage,
      'status': status.name,
      'genre': genre,
      'start_date': startDate?.toIso8601String(),
      'finish_date': finishDate?.toIso8601String(),
      'notes': notes,
      'created_at': createdAt.toIso8601String(),
    };
  }

  // Convertir une entité en modèle
  factory BookModel.fromEntity(Book book) {
    return BookModel(
      id: book.id,
      userId: book.userId,
      title: book.title,
      author: book.author,
      coverImagePath: book.coverImagePath,
      totalPages: book.totalPages,
      currentPage: book.currentPage,
      status: book.status,
      genre: book.genre,
      startDate: book.startDate,
      finishDate: book.finishDate,
      notes: book.notes,
      createdAt: book.createdAt,
    );
  }
}