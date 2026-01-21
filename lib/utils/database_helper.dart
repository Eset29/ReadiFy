// Database helper sınıfı
class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('readify.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT UNIQUE,
        email TEXT UNIQUE,
        password TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE books (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT,
        author TEXT,
        category TEXT,
        cover_image TEXT,
        file_path TEXT,
        description TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE favorites (
        user_id INTEGER,
        book_id INTEGER,
        FOREIGN KEY(user_id) REFERENCES users(id),
        FOREIGN KEY(book_id) REFERENCES books(id),
        PRIMARY KEY(user_id, book_id)
      )
    ''');

    await db.execute('''
      CREATE TABLE reading_progress (
        user_id INTEGER,
        book_id INTEGER,
        last_page INTEGER,
        last_read TIMESTAMP,
        FOREIGN KEY(user_id) REFERENCES users(id),
        FOREIGN KEY(book_id) REFERENCES books(id),
        PRIMARY KEY(user_id, book_id)
      )
    ''');
  }

  // CRUD işlemleri için metodlar...
}
