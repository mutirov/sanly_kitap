import 'package:flutter/material.dart';
import 'package:sanly_kitap/features/read/domain/entities/mock_book.dart';

class BooksDetailPage extends StatelessWidget {
  final Book book;
  const BooksDetailPage({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor:  Colors.grey[800],
        title: Text(book.title),
      ),
      body: Center(
        child: Text('Book details will be shown here.'),
      ),
    );
  }
}