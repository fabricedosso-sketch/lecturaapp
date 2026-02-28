import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:lectura/core/constants/app_constants.dart';

class DatabaseHelper {
  // Pattern Singleton : une seule instance dans toute l'app
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  // Getter qui initialise la DB si elle n'existe pas encore
  Future get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }
  Future _initDatabase() async {
    final path = join(await getDatabasesPath(), AppConstants.dbName);

    return await openDatabase(
      path,
      version: AppConstants.dbVersion,
      onCreate: _createTables,
    );
  }

    Future _createTables(Database db, int version) async {
    // Table utilisateurs
    await db.execute('''
      CREATE TABLE ${AppConstants.tableUsers} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        last_name TEXT NOT NULL,
        first_name TEXT NOT NULL,
        date_of_birthday TEXT NOT NULL,
        gender TEXT NOT NULL,
        avatar_path TEXT,
        email TEXT UNIQUE NOT NULL,
        phone_number TEXT,
        password_hash TEXT NOT NULL,
        created_at TEXT NOT NULL
      )
    ''');

    // Table livres
    await db.execute('''
      CREATE TABLE ${AppConstants.tableBooks} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        title TEXT NOT NULL,
        author TEXT NOT NULL,
        cover_image_path TEXT,
        total_pages INTEGER NOT NULL,
        current_page INTEGER DEFAULT 0,
        status TEXT NOT NULL DEFAULT 'reading',
        genre TEXT NOT NULL,
        start_date TEXT,
        finish_date TEXT,
        notes TEXT,
        created_at TEXT NOT NULL,
        FOREIGN KEY (user_id) REFERENCES users(id)
      )
    ''');
  }
}
