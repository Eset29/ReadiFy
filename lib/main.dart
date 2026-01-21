import 'package:flutter/material.dart';
import 'package:flutter_application_1/utils/database_helper.dart';
import 'package:flutter_application_1/services/auth_service.dart';
import 'package:flutter_application_1/services/book_service.dart';
import 'package:flutter_application_1/services/favorite_service.dart';
import 'package:flutter_application_1/services/reading_progress_service.dart';
import 'package:flutter_application_1/views/auth/login_screen.dart';
import 'package:flutter_application_1/views/home/home_screen.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final dbHelper = DatabaseHelper.instance;
  await dbHelper.database;

  runApp(MyApp(dbHelper: dbHelper));
}

class MyApp extends StatelessWidget {
  final DatabaseHelper dbHelper;

  const MyApp({required this.dbHelper, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Readify',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: FutureBuilder<bool>(
        future: _checkIfLoggedIn(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            if (snapshot.data!) {
              return HomeScreen(
                bookService: BookService(dbHelper),
                favoriteService: FavoriteService(dbHelper),
              );
            } else {
              return LoginScreen(
                authService: AuthService(dbHelper),
                onLoginSuccess: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder:
                          (context) => HomeScreen(
                            bookService: BookService(dbHelper),
                            favoriteService: FavoriteService(dbHelper),
                          ),
                    ),
                  );
                },
              );
            }
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  Future<bool> _checkIfLoggedIn() async {
    // Basit örnek için false döndürüyoruz
    return false;
  }
}
