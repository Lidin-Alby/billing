import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future get database async {
    if (_database != null) return _database;
    _database = await _initDB('billing.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return await openDatabase(
      path,
      version: 1,
      onConfigure: _config,
      onCreate: _createDB,
    );
  }

  Future _config(Database db) async {
    await db.execute('PRAGMA foreign_keys=ON');
  }

  Future _createDB(Database db, int version) async {
    final customers =
        '''CREATE TABLE customers(id INTEGER PRIMARY KEY AUTOINCREMENT, mobile TEXT NOT NULL UNIQUE,
        name TEXT NOT NULL, gst_no TEXT, business_name TEXT, address TEXT NOT NULL, created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP)''';

    final inventory =
        '''CREATE TABLE inventory(id INTEGER PRIMARY KEY AUTOINCREMENT, model_no NOT NULL UNIQUE,
                      item_name TEXT NOT NULL, price REAL NOT NULL, qty INTEGER DEFAULT 1)''';

    final orders = '''CREATE TABLE orders''';
    await db.execute(customers);
  }
}
