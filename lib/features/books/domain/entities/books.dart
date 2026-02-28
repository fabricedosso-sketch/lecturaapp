enum ReadingStatus { reading, finished }

class Book {
  final int? id;
  final int userId;
  final String title;
  final String author;
  final String? coverImagePath;
  final int totalPages;
  final int currentPage;
  final ReadingStatus status;
  final String genre;
  final DateTime? startDate;
  final DateTime? finishDate;
  final String? notes;
  final DateTime createdAt;

  const Book({
    this.id,
    required this.userId,
    required this.title,
    required this.author,
    this.coverImagePath,
    required this.totalPages,
    this.currentPage = 0,
    this.status = ReadingStatus.reading,
    required this.genre,
    this.startDate,
    this.finishDate,
    this.notes,
    required this.createdAt,
  });

  // Propriété calculée : progression en %
  double get progressPercentage => 
    totalPages > 0 ? (currentPage / totalPages) * 100 : 0;

  // Copier avec modifications (pattern immutable)
  Book copyWith({
    int? currentPage,
    ReadingStatus? status,
    String? notes,
    DateTime? finishDate,
  }) {
    return Book(
      id: id,
      userId: userId,
      title: title,
      author: author,
      coverImagePath: coverImagePath,
      totalPages: totalPages,
      currentPage: currentPage ?? this.currentPage,
      status: status ?? this.status,
      genre: genre,
      startDate: startDate,
      finishDate: finishDate ?? this.finishDate,
      notes: notes ?? this.notes,
      createdAt: createdAt,
    );
  }
}