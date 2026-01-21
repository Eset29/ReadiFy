import 'package:flutter/material.dart';
import '../models/book.dart';

class BookCard extends StatelessWidget {
  final Book book;
  final VoidCallback onTap;

  const BookCard({required this.book, required this.onTap, Key? key})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        child: Column(
          children: [
            Image.network(book.coverImage, height: 150, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                book.title,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            Text(book.author, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
