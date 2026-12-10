import '../../../core/database/db_base.dart';

class AppointmentDB extends DBBaseTable {
  AppointmentDB._();
  static final AppointmentDB instance = AppointmentDB._();

  @override
  String get tableName => 'appointments';

  static const sqlTable = '''
    CREATE TABLE IF NOT EXISTS appointments (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      condition_id INTEGER REFERENCES conditions(id) ON DELETE SET NULL,
      title TEXT NOT NULL,
      doctor_name TEXT,
      location TEXT,
      scheduled_at TEXT NOT NULL,
      remind_24h INTEGER NOT NULL DEFAULT 1,
      remind_1h INTEGER NOT NULL DEFAULT 1)
  ''';

  static const sqlIndexes = [
    'CREATE INDEX IF NOT EXISTS idx_appointments_scheduled ON appointments(scheduled_at)',
  ];

  Future<List<Map<String, dynamic>>> getWithCondition() async {
    final db = await getDatabase();
    return db.rawQuery('''
      SELECT a.*, c.title AS condition_title
      FROM appointments a
      LEFT JOIN conditions c ON c.id = a.condition_id
      ORDER BY a.scheduled_at ASC
    ''');
  }

  Future<List<Map<String, dynamic>>> getUpcoming(String fromIso) {
    return getRecords(
      where: 'scheduled_at >= ?',
      whereArgs: [fromIso],
      orderBy: 'scheduled_at ASC',
    );
  }

  Future<List<Map<String, dynamic>>> getBetween(String fromIso, String toIso) {
    return getRecords(
      where: 'scheduled_at >= ? AND scheduled_at < ?',
      whereArgs: [fromIso, toIso],
      orderBy: 'scheduled_at ASC',
    );
  }

  Future<List<Map<String, dynamic>>> getByCondition(int conditionId) {
    return getRecords(
      where: 'condition_id = ?',
      whereArgs: [conditionId],
      orderBy: 'scheduled_at DESC',
    );
  }
}
