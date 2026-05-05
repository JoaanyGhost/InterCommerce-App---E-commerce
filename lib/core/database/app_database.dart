import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'tables.dart';

class AppDatabase {
  static final AppDatabase _instance = AppDatabase._internal();
  static Database? _database;

  factory AppDatabase() => _instance;

  AppDatabase._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, 'inter_commerce.db');

    return await openDatabase(
      path,
      version: 2,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
      onOpen: (db) async {
        // Verify tables exist
        await _verifyTables(db);
      },
    );
  }

  Future<void> _verifyTables(Database db) async {
    try {
      // Check if favorites table exists
      final result = await db.rawQuery(
        "SELECT name FROM sqlite_master WHERE type='table' AND name='${DatabaseTables.favorites}'",
      );

      if (result.isEmpty) {
        // Create favorites table if it doesn't exist
        await db.execute('''
          CREATE TABLE ${DatabaseTables.favorites} (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            product_id INTEGER NOT NULL,
            title TEXT NOT NULL,
            price REAL NOT NULL,
            image TEXT,
            added_at TEXT NOT NULL,
            UNIQUE(product_id)
          )
        ''');
      }
    } catch (e) {
      // Table might already exist, that's okay
      print('Table verification: $e');
    }
  }

  Future<void> _onCreate(Database db, int version) async {
    // Create Products Table
    await db.execute('''
      CREATE TABLE ${DatabaseTables.products} (
        id INTEGER PRIMARY KEY,
        title TEXT NOT NULL,
        price REAL NOT NULL,
        description TEXT,
        category TEXT,
        image TEXT,
        rating_rate REAL,
        cached_at TEXT NOT NULL
      )
    ''');

    // Create Cart Table
    await db.execute('''
      CREATE TABLE ${DatabaseTables.cart} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        product_id INTEGER NOT NULL,
        title TEXT NOT NULL,
        price REAL NOT NULL,
        image TEXT,
        quantity INTEGER NOT NULL,
        UNIQUE(product_id)
      )
    ''');

    // Create Favorites Table
    await db.execute('''
      CREATE TABLE ${DatabaseTables.favorites} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        product_id INTEGER NOT NULL,
        title TEXT NOT NULL,
        price REAL NOT NULL,
        image TEXT,
        added_at TEXT NOT NULL,
        UNIQUE(product_id)
      )
    ''');
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    // Handle database upgrades here
    if (oldVersion < 2) {
      try {
        // Try to add favorites table
        await db.execute('''
          CREATE TABLE IF NOT EXISTS ${DatabaseTables.favorites} (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            product_id INTEGER NOT NULL,
            title TEXT NOT NULL,
            price REAL NOT NULL,
            image TEXT,
            added_at TEXT NOT NULL,
            UNIQUE(product_id)
          )
        ''');
      } catch (e) {
        print('Error creating favorites table: $e');
      }
    }
  }

  Future<void> clearDatabase() async {
    final db = await database;
    await db.delete(DatabaseTables.products);
    await db.delete(DatabaseTables.cart);
    await db.delete(DatabaseTables.favorites);
  }

  /// Reset the entire database - use only when there are migration issues
  Future<void> resetDatabase() async {
    try {
      final databasesPath = await getDatabasesPath();
      final path = join(databasesPath, 'inter_commerce.db');

      // Close existing connection
      if (_database != null) {
        await _database!.close();
        _database = null;
      }

      // Delete the database file
      await deleteDatabase(path);

      // Reinitialize
      _database = await _initDatabase();
    } catch (e) {
      print('Error resetting database: $e');
    }
  }

  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}
