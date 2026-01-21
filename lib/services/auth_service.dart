// Örnek AuthService sınıfı
class AuthService {
  final DatabaseHelper dbHelper;

  AuthService(this.dbHelper);

  Future<int> register(String username, String email, String password) async {
    final db = await dbHelper.database;
    return await db.insert('users', {
      'username': username,
      'email': email,
      'password': password, // Gerçek uygulamada hash'lenmeli
    });
  }

  Future<Map<String, dynamic>?> login(String email, String password) async {
    final db = await dbHelper.database;
    final result = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );
    return result.isNotEmpty ? result.first : null;
  }
}
