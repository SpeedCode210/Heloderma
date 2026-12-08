import 'package:sqflite/sqflite.dart';
import 'db_helper.dart';

abstract class DBBaseTable{
  String get tableName;
  Future<Database> getDatabase() => DBHelper.getDatabase();

  Future<List<Map<String, dynamic>>> getRecords({String? where, List<Object?>? whereArgs, String? orderBy})async{
    final db = await getDatabase();
    return db.query(
      tableName,
      where: where,
      whereArgs: whereArgs,
      orderBy: orderBy ?? 'id DESC',
    );
  }

  Future<Map<String, dynamic>?> getRecord(int id) async {
    final db = await getDatabase();
    final rows = await db.query(tableName, where: 'id = ?', whereArgs: [id], limit: 1);
    return rows.isEmpty ? null : rows.first;
  }

  Future<int> insertRecord(Map<String, dynamic> data) async {
    final db = await getDatabase();
    return db.insert(tableName, data);
  }

  Future<int> updateRecord(int id, Map<String, dynamic> data) async{
    final db = await getDatabase();
    return db.update(tableName, data, where: 'id = ?', whereArgs: [id]);
  }

  Future<int> deleteRecord(int id) async {
    final db = await getDatabase();
    return db.delete(tableName, where: 'id = ?', whereArgs: [id]);
  }
}