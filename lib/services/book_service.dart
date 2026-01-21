// Kitap repository sınıfı
class BookRepository {
  final DatabaseHelper dbHelper;

  BookRepository(this.dbHelper);

  Future<List<Book>> getBooksByCategory(String category) async {
    final db = await dbHelper.database;
    final result = await db.query(
      'books',
      where: 'category = ?',
      whereArgs: [category],
    );
    return result.map((json) => Book.fromJson(json)).toList();
  }

  Future<List<Book>> searchBooks(String query) async {
    final db = await dbHelper.database;
    final result = await db.query(
      'books',
      where: 'title LIKE ? OR author LIKE ?',
      whereArgs: ['%$query%', '%$query%'],
    );
    return result.map((json) => Book.fromJson(json)).toList();
  }
}
