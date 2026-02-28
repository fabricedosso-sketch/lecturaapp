import 'package:flutter/material.dart';
import 'package:lectura/features/books/domain/entities/books.dart';

class BookDetailPage extends StatefulWidget {
  const BookDetailPage({super.key, required Book book});

  @override
  State<BookDetailPage> createState() => _BookDetailPageState();
}

class _BookDetailPageState extends State<BookDetailPage> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}