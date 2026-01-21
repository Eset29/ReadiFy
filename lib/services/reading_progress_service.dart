// ReadingProgress servisi
class ReadingProgressService {
  final DatabaseHelper dbHelper;

  ReadingProgressService(this.dbHelper);

  Future<void> saveProgress(int userId, int bookId, int page) async {
    final db = await dbHelper.database;
    await db.insert('reading_progress', {
      'user_id': userId,
      'book_id': bookId,
      'last_page': page,
      'last_read': DateTime.now().toString(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<int?> getLastPage(int userId, int bookId) async {
    final db = await dbHelper.database;
    final result = await db.query(
      'reading_progress',
      where: 'user_id = ? AND book_id = ?',
      whereArgs: [userId, bookId],
    );
    return result.isNotEmpty ? result.first['last_page'] as int? : null;
  }
}
