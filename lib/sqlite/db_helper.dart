import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DbHelper {
  static const dbName = "tasks.db";
  static const table = "tasks";

  static Future<Database> openDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, dbName);

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, _) async {
        await db.execute("""
        CREATE TABLE $table (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          title TEXT NOT NULL,
          description TEXT,
          isCompleted INTEGER DEFAULT 0
        );
        """);
      },
    );
  }

  static Future<List<Map<String, dynamic>>> search(String keyword, int limit, int offset) async {
    final db = await openDb();
    return db.query(
      table,
      where: "title LIKE ?",
      whereArgs: ["%$keyword%"],
      limit: limit,
      offset: offset,
      orderBy: "id DESC",
    );
  }

  static Future<int> insert(Map<String, dynamic> data) async {
    final db = await openDb();
    return db.insert(table, data);
  }

  static Future<int> update(int id, Map<String, dynamic> data) async {
    final db = await openDb();
    return db.update(table, data, where: "id=?", whereArgs: [id]);
  }

  static Future<int> delete(int id) async {
    final db = await openDb();
    return db.delete(table, where: "id=?", whereArgs: [id]);
  }
}
