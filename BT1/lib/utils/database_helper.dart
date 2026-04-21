import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'dart:developer' as developer;

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();
  static Database? _database;

  DatabaseHelper._privateConstructor();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    try {
      String databasesPath = await getDatabasesPath();
      String path = join(databasesPath, 'notes.db');
      developer.log('Initializing database at: $path', name: 'DatabaseHelper');
      return await openDatabase(
        path,
        version: 1,
        onCreate: _onCreate,
      );
    } catch (e, st) {
      developer.log('Failed to open database: $e', name: 'DatabaseHelper', error: e, stackTrace: st);
      rethrow;
    }
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE notes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        content TEXT NOT NULL
      )
    ''');
  }

  // CRUD
  Future<int> insert(Map<String, dynamic> row) async {
    try {
      Database db = await instance.database;
      return await db.insert('notes', row);
    } catch (e, st) {
      developer.log('Insert failed: $e', name: 'DatabaseHelper', error: e, stackTrace: st);
      rethrow;
    }
  }

  Future<List<Map<String, dynamic>>> queryAll() async {
    try {
      Database db = await instance.database;
      return await db.query('notes', orderBy: 'id DESC');
    } catch (e, st) {
      developer.log('Query failed: $e', name: 'DatabaseHelper', error: e, stackTrace: st);
      rethrow;
    }
  }

  Future<int> update(Map<String, dynamic> row) async {
    try {
      Database db = await instance.database;
      int id = row['id'];
      return await db.update('notes', row, where: 'id = ?', whereArgs: [id]);
    } catch (e, st) {
      developer.log('Update failed: $e', name: 'DatabaseHelper', error: e, stackTrace: st);
      rethrow;
    }
  }

  Future<int> delete(int id) async {
    try {
      Database db = await instance.database;
      return await db.delete('notes', where: 'id = ?', whereArgs: [id]);
    } catch (e, st) {
      developer.log('Delete failed: $e', name: 'DatabaseHelper', error: e, stackTrace: st);
      rethrow;
    }
  }
}