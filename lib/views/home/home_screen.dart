import 'package:flutter/material.dart';
import '../../models/book.dart';
import '../../services/book_service.dart';
import '../../widgets/book_card.dart';
import '../../widgets/category_chip.dart';

class HomeScreen extends StatefulWidget {
  final BookService bookService;

  const HomeScreen({required this.bookService, Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Book> _books = [];
  String _selectedCategory = 'Tümü';

  @override
  void initState() {
    super.initState();
    _loadBooks();
  }

  Future<void> _loadBooks() async {
    final books = await widget.bookService.getBooksByCategory(
      _selectedCategory,
    );
    setState(() {
      _books = books;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Readify'),
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              // Arama işlevselliği
            },
          ),
        ],
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                CategoryChip(
                  label: 'Tümü',
                  isSelected: _selectedCategory == 'Tümü',
                  onTap: () {
                    setState(() {
                      _selectedCategory = 'Tümü';
                      _loadBooks();
                    });
                  },
                ),
                // Diğer kategoriler...
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.7,
              ),
              itemCount: _books.length,
              itemBuilder: (context, index) {
                return BookCard(
                  book: _books[index],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder:
                            (context) => BookDetailScreen(book: _books[index]),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
