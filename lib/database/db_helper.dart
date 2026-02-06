import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  static Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), 'arsip.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE dokumen (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            judul TEXT,
            jenis TEXT,
            filename TEXT,
            ukuran TEXT,
            download INTEGER
          )
        ''');
      },
    );
  }

  // ================= INSERT DOKUMEN =================
  static Future<void> insertDokumen(Map<String, dynamic> data) async {
    final db = await database;
    await db.insert('dokumen', data);
  }

  // ================= GET BY JENIS =================
  static Future<List<Map<String, dynamic>>> getByJenis(String jenis) async {
    final db = await database;
    return db.query(
      'dokumen',
      where: 'jenis = ?',
      whereArgs: [jenis],
      orderBy: 'id DESC',
    );
  }
}
