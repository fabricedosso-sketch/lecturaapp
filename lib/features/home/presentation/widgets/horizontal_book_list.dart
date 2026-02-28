import 'package:flutter/material.dart';
import 'package:lectura/core/theme/app_textstyles.dart';
import 'package:lectura/features/books/domain/entities/books.dart';
import 'package:lectura/features/home/presentation/widgets/book_card_home.dart';

class HorizontalBookList extends StatelessWidget {
  final List<Book> books;

  const HorizontalBookList({super.key, required this.books});

  @override
  Widget build(BuildContext context) {
    // Aucun livre → afficher un message centré
    if (books.isEmpty) {
      return SizedBox(
        height: 100,
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(Icons.menu_book_outlined,
                color: Colors.grey[400], size: 28),
            const SizedBox(height: 10),
            Text(
              'Aucun livre pour l\'instant',
              style: AppTextStyle.withColor(
                  AppTextStyle.bodySmall, Colors.grey[400]!),
            ),
          ],
        ),
      );
    }

    // Livres présents → liste horizontale avec BookCardHome
    return SizedBox(
      height: 100,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: books.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          return BookCardHome(book: books[index]);
        },
      ),
    );
  }
}



