import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as p;
import 'dart:async';

class StorageService {
  static Database? _db;

  static Future<void> init() async {
    final dbPath = await getDatabasesPath();
    final path = p.join(dbPath, 'kyc_demo.db');
    _db = await openDatabase(path, version: 1, onCreate: (db, v) async {
      await db.execute('''
        CREATE TABLE pending(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          type TEXT,
          file_path TEXT,
          status TEXT
        )
      ''');
    });
  }

  static Future<bool> savePending(String type, String filePath) async {
    if (_db == null) return false;
    await _db!.insert('pending', {'type': type, 'file_path': filePath, 'status': 'pending'});
    return true;
  }

  static Future<List<Map<String, dynamic>>> getPending() async {
    if (_db == null) return [];
    final rows = await _db!.query('pending', orderBy: 'id DESC');
    return rows;
  }

  static Future<void> markDone(String filePath) async {
    if (_db == null) return;
    await _db!.update('pending', {'status': 'done'}, where: 'file_path = ?', whereArgs: [filePath]);
  }
}
