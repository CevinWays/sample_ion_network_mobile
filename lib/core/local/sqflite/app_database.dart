import 'package:injectable/injectable.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

/// Nama-nama tabel database.
///
/// Tambahkan tabel baru di sini untuk konsistensi penamaan.
/// Buat statement CREATE TABLE di [AppDatabase._migrations].
abstract final class DbTables {
  // static const String users = 'users';
  // static const String transactions = 'transactions';
}

/// Helper sqflite untuk data relasional / kompleks.
///
/// Gunakan untuk data yang butuh query, relasi antar tabel,
/// aggregation, atau volume besar (histori transaksi, dsb.).
///
/// Database di-lazy-init saat pertama kali diakses via [database].
///
/// Contoh penggunaan di data source:
/// ```dart
/// @lazySingleton
/// class UserLocalDataSource {
///   UserLocalDataSource(this._appDb);
///   final AppDatabase _appDb;
///
///   Future<List<Map<String, dynamic>>> getAll() async {
///     final db = await _appDb.database;
///     return db.query('users', orderBy: 'name ASC');
///   }
///
///   Future<int> insert(Map<String, dynamic> row) async {
///     final db = await _appDb.database;
///     return db.insert('users', row,
///         conflictAlgorithm: ConflictAlgorithm.replace);
///   }
/// }
/// ```
@lazySingleton
class AppDatabase {
  static const String _dbName = 'ion_network.db';
  static const int _version = 1;

  Database? _db;

  /// Lazy getter — membuka database hanya saat pertama kali diakses.
  Future<Database> get database async => _db ??= await _open();

  // ---------------------------------------------------------------------------
  // Open & migrations
  // ---------------------------------------------------------------------------

  Future<Database> _open() async {
    final dbPath = await getDatabasesPath();
    final path = p.join(dbPath, _dbName);

    return openDatabase(
      path,
      version: _version,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
      onConfigure: _onConfigure,
    );
  }

  Future<void> _onConfigure(Database db) async {
    await db.execute('PRAGMA foreign_keys = ON');
  }

  Future<void> _onCreate(Database db, int version) async {
    final batch = db.batch();
    for (var v = 1; v <= version; v++) {
      _migrations[v]?.call(batch);
    }
    await batch.commit(noResult: true);
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    final batch = db.batch();
    for (var v = oldVersion + 1; v <= newVersion; v++) {
      _migrations[v]?.call(batch);
    }
    await batch.commit(noResult: true);
  }

  /// Map versi → statements migrasi.
  ///
  /// Setiap kenaikan versi database, tambahkan entry baru di sini.
  /// Jangan pernah mengubah entry versi lama yang sudah release.
  ///
  /// Contoh:
  /// ```dart
  /// 1: (batch) {
  ///   batch.execute('''
  ///     CREATE TABLE users (
  ///       id    INTEGER PRIMARY KEY AUTOINCREMENT,
  ///       name  TEXT    NOT NULL,
  ///       email TEXT    NOT NULL UNIQUE,
  ///       created_at TEXT NOT NULL DEFAULT (datetime('now'))
  ///     )
  ///   ''');
  /// },
  /// 2: (batch) {
  ///   batch.execute('ALTER TABLE users ADD COLUMN avatar_url TEXT');
  /// },
  /// ```
  static final Map<int, void Function(Batch)> _migrations = {
    // 1: (batch) { ... },
  };

  // ---------------------------------------------------------------------------
  // Dispose
  // ---------------------------------------------------------------------------

  @disposeMethod
  Future<void> close() async {
    await _db?.close();
    _db = null;
  }
}
