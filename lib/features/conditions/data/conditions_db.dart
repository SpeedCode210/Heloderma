import '../../../core/database/db_base.dart';

class ConditionDB extends DBBaseTable {
  ConditionDB._();
  static final ConditionDB instance = ConditionDB._();

  @override
  String get tableName => 'conditions';

  static const sqlTable = '''
    CREATE TABLE IF NOT EXISTS conditions (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      title TEXT NOT NULL,
      description TEXT,
      color_hex TEXT,
      icon TEXT,
      followed_since TEXT,
      created_at TEXT NOT NULL)
  ''';

  Future<List<Map<String, dynamic>>> getWithCounts() async {
    final db = await getDatabase();
    return db.rawQuery('''
      SELECT c.*,
        (SELECT COUNT(*) FROM treatments   WHERE condition_id = c.id) AS treatments_count,
        (SELECT COUNT(*) FROM appointments WHERE condition_id = c.id) AS appointments_count,
        (SELECT COUNT(*) FROM visits       WHERE condition_id = c.id) AS visits_count,
        (SELECT COUNT(*) FROM documents    WHERE condition_id = c.id) AS documents_count
      FROM conditions c
      ORDER BY c.title COLLATE NOCASE ASC
    ''');
  }

  Future<int?> findOrCreateId(String title) async {
    final name = title.trim();
    if (name.isEmpty) return null;
    final found = await getRecords(
      where: 'LOWER(title) = ?',
      whereArgs: [name.toLowerCase()],
    );
    if (found.isNotEmpty) return found.first['id'] as int;
    return insertRecord({
      'title': name,
      'created_at': DateTime.now().toIso8601String(),
    });
  }
}
