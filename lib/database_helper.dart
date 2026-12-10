import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

final dbHelper = DatabaseHelper.instance;

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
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

    final invoiceSequences =
        '''CREATE TABLE invoice_sequences(pattern TEXT PRIMARY KEY, last_number INTEGER NOT NULL DEFAULT 0)''';

    final orders =
        '''CREATE TABLE orders(id INTEGER PRIMARY KEY AUTOINCREMENT, invoice_no TEXT NOT NULL UNIQUE,
          customer_id NOT NULL,amount REAL NOT NULL, date TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP, payment_status TEXT )''';

    final orderItems =
        '''CREATE TABLE order_items(id INTEGER PRIMARY KEY AUTOINCREMENT, order_id NOT NULL, item_id NOT NULL,
            qty INTEGER NOT NULL, price REAL NOT NULL, FOREIGN KEY (order_id) REFERENCES orders (id) ON DELETE CASCADE) ''';

    await db.execute(customers);
    await db.execute(invoiceSequences);
    await db.execute(inventory);
    await db.execute(orders);
    await db.execute(orderItems);
  }
}
