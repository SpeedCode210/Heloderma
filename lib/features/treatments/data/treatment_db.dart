import '../../../core/database/db_base.dart';

class TreatmentDB extends DBBaseTable {
  TreatmentDB._();
  static final TreatmentDB instance = TreatmentDB._();

  @override
  String get tableName => 'treatments';

  static const sqlTable = '''
    CREATE TABLE IF NOT EXISTS treatments (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      condition_id INTEGER REFERENCES conditions(id) ON DELETE SET NULL,
      medication TEXT NOT NULL,
      dose TEXT NOT NULL,
      period_days INTEGER NOT NULL,
      times_json TEXT NOT NULL,
      start_date TEXT NOT NULL,
      end_date TEXT,
      remind INTEGER NOT NULL DEFAULT 1,
      created_at TEXT NOT NULL)
  ''';

  Future<List<Map<String, dynamic>>> getWithCondition() async {
    final db = await getDatabase();
    return db.rawQuery('''
      SELECT t.*, c.title AS condition_title
      FROM treatments t
      LEFT JOIN conditions c ON c.id = t.condition_id
      ORDER BY t.medication COLLATE NOCASE ASC
    ''');
  }

  Future<List<Map<String, dynamic>>> getActiveOn(String dayIso) {
    return getRecords(
      where: 'start_date <= ? AND (end_date IS NULL OR end_date >= ?)',
      whereArgs: [dayIso, dayIso],
      orderBy: 'medication COLLATE NOCASE ASC',
    );
  }
}