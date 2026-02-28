import 'dart:io';
import 'package:flutter/material.dart';
import 'package:lectura/core/theme/app_themes.dart';
import 'package:lectura/features/books/domain/entities/books.dart';
import 'package:lectura/features/reading/presentation/pages/book_detail_page.dart';

class BookCardHome extends StatelessWidget {
  final Book book;

  const BookCardHome({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // ★ Naviguer vers BookDetailPage
        Navigator.of(context).push(MaterialPageRoute(
          builder: (_) => BookDetailPage(book: book),
        ));
      },
      child: SizedBox(
        width: 90,
        child: Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: AppThemes.cardColor,
                  borderRadius: BorderRadius.circular(12),
                  image: book.coverImagePath != null
                      ? DecorationImage(
                          image: FileImage(File(book.coverImagePath!)),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                // Icône si pas de cover
                child: book.coverImagePath == null
                    ? Center(
                        child: Icon(Icons.book_outlined,
                            color: Colors.grey[400], size: 28),
                      )
                    : null,
              ),
            ),
      ),
    );
  }
}