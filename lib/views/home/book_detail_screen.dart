import 'package:flutter/material.dart';
import '../../models/book.dart';
import '../../services/favorite_service.dart';
import '../reader/reader_screen.dart';

class BookDetailScreen extends StatelessWidget {
  final Book book;
  final FavoriteService favoriteService;

  const BookDetailScreen({
    required this.book,
    required this.favoriteService,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(book.title)),
      body: Column(
        children: [
          Image.network(book.coverImage),
          Text(book.author),
          Text(book.description),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ReaderScreen(book: book),
                ),
              );
            },
            child: Text('Okumaya Başla'),
          ),
          FutureBuilder<bool>(
            future: favoriteService.isBookFavorite(
              1,
              book.id,
            ), // Kullanıcı ID'si geçici
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                return IconButton(
                  icon: Icon(
                    snapshot.data! ? Icons.favorite : Icons.favorite_border,
                    color: Colors.red,
                  ),
                  onPressed: () {
                    favoriteService.toggleFavorite(1, book.id);
                  },
                );
              }
              return CircularProgressIndicator();
            },
          ),
        ],
      ),
    );
  }
}
