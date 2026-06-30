import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  static final AppDatabase instance = AppDatabase._init();
  static Database? _database;

  AppDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('solo_lifeeling.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
CREATE TABLE quests (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  description TEXT,
  category TEXT NOT NULL,
  xp INTEGER NOT NULL DEFAULT 0,
  reward TEXT,
  start_date TEXT NOT NULL,
  end_date TEXT,
  status TEXT NOT NULL DEFAULT 'pending',
  created_at TEXT NOT NULL,
  updated_at TEXT NOT NULL
)
''');

    await db.execute('''
CREATE TABLE character (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL DEFAULT 'Hero',
  avatar TEXT,
  current_xp INTEGER NOT NULL DEFAULT 0
)
''');

    // Seed character
    await db.insert('character', {
      'id': 1,
      'name': 'Hero',
      'current_xp': 0,
    });
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
