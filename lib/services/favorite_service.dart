// Favori servisi
class FavoriteService {
  final DatabaseHelper dbHelper;

  FavoriteService(this.dbHelper);

  Future<void> toggleFavorite(int userId, int bookId) async {
    final db = await dbHelper.database;
    final isFavorite = await isBookFavorite(userId, bookId);

    if (isFavorite) {
      await db.delete(
        'favorites',
        where: 'user_id = ? AND book_id = ?',
        whereArgs: [userId, bookId],
      );
    } else {
      await db.insert('favorites', {'user_id': userId, 'book_id': bookId});
    }
  }

  Future<bool> isBookFavorite(int userId, int bookId) async {
    final db = await dbHelper.database;
    final result = await db.query(
      'favorites',
      where: 'user_id = ? AND book_id = ?',
      whereArgs: [userId, bookId],
    );
    return result.isNotEmpty;
  }

  Future<List<Book>> getFavorites(int userId) async {
    final db = await dbHelper.database;
    final result = await db.rawQuery(
      '''
      SELECT books.* FROM books
      INNER JOIN favorites ON books.id = favorites.book_id
      WHERE favorites.user_id = ?
    ''',
      [userId],
    );
    return result.map((json) => Book.fromJson(json)).toList();
  }
}
