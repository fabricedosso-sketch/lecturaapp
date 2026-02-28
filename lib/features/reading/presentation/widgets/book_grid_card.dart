
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:lectura/core/theme/app_textstyles.dart';
import 'package:lectura/core/theme/app_themes.dart';
import 'package:lectura/features/books/domain/entities/books.dart';
import 'package:lectura/features/reading/presentation/pages/book_detail_page.dart';

class BookGridCard extends StatelessWidget {
  final Book book;
  const BookGridCard({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // ★ Naviguer vers BookDetailPage
        Navigator.of(context).push(MaterialPageRoute(
          builder: (_) => BookDetailPage(book: book),
        ));
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Cover du livre
          Expanded(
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
            ),
          ),
          const SizedBox(height: 8),
          // Titre
          Text(
            book.title,
            style: AppTextStyle.withColor(AppTextStyle.bodySmall, Colors.black),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}