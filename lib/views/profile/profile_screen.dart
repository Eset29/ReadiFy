import 'package:flutter/material.dart';
import '../../services/favorite_service.dart';

class ProfileScreen extends StatelessWidget {
  final FavoriteService favoriteService;

  const ProfileScreen({required this.favoriteService, Key? key})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profil')),
      body: FutureBuilder<List<Book>>(
        future: favoriteService.getFavorites(1), // Kullanıcı ID'si geçici
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final book = snapshot.data![index];
                return ListTile(
                  title: Text(book.title),
                  subtitle: Text(book.author),
                );
              },
            );
          }
          return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
