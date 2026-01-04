import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  static final _databaseName = 'expense_tracker.db';
  static final _databaseVersion = 4;

  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _databaseName);
    final database = await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
    return database;
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE categories (
        id INTEGER PRIMARY KEY,
        name TEXT NOT NULL,
        color INTEGER,
        icon TEXT,
        createdAt TEXT NOT NULL,
        updatedAt TEXT
      );
    ''');

    await db.execute('''
      CREATE TABLE expenses (
        id INTEGER PRIMARY KEY,
        note TEXT,
        amount REAL NOT NULL,
        date TEXT NOT NULL,
        category_id INTEGER NOT NULL,
        createdAt TEXT NOT NULL,
        updatedAt TEXT,
        FOREIGN KEY (category_id) REFERENCES categories(id)
      );
    ''');
  }

  Future _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      // Create income table
      await db.execute('''
      CREATE TABLE incomes (
        id INTEGER PRIMARY KEY,
        note TEXT,
        amount REAL NOT NULL,
        date TEXT NOT NULL,
        createdAt TEXT NOT NULL,
        updatedAt TEXT
      );
    ''');

      // Create savings table
      await db.execute('''
      CREATE TABLE savings (
        id INTEGER PRIMARY KEY,
        title TEXT NOT NULL,
        targetAmount REAL NOT NULL,
        savedAmount REAL NOT NULL,
        createdAt TEXT NOT NULL,
        updatedAt TEXT
      );
    ''');
    }

    if (oldVersion < 3) {
      // Create budgets table
      await db.execute('''
      CREATE TABLE budgets (
        id INTEGER PRIMARY KEY,
        amount REAL NOT NULL,
        category_id INTEGER NOT NULL,
        fromDate TEXT NOT NULL,
        toDate TEXT NOT NULL,
        createdAt TEXT NOT NULL,
        updatedAt TEXT,
        FOREIGN KEY (category_id) REFERENCES categories(id)
      );
    ''');
    }

    if (oldVersion < 4) {
      // Add color and icon columns to categories table
      await db.execute('ALTER TABLE categories ADD COLUMN color INTEGER');
      await db.execute('ALTER TABLE categories ADD COLUMN icon TEXT');
    }
  }

  Future close() async {
    final db = await database;
    db.close();
  }
}
