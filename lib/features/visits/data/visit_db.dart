import '../../../core/database/db_base.dart';

class VisitDB extends DBBaseTable {
  VisitDB._();
  static final VisitDB instance = VisitDB._();

  @override
  String get tableName => 'visits';

  static const sqlTable = '''
    CREATE TABLE IF NOT EXISTS visits (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      condition_id INTEGER REFERENCES conditions(id) ON DELETE SET NULL,
      title TEXT NOT NULL,
      clinic_or_doctor TEXT,
      specialty TEXT,
      visited_at TEXT NOT NULL,
      summary TEXT)
  ''';

  static const sqlIndexes = [
    'CREATE INDEX IF NOT EXISTS idx_visits_visited ON visits(visited_at)',
  ];

  Future<List<Map<String, dynamic>>> getByCondition(int conditionId) {
    return getRecords(
      where: 'condition_id = ?',
      whereArgs: [conditionId],
      orderBy: 'visited_at DESC',
    );
  }
}
