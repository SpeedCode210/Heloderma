import 'package:sqflite/sqflite.dart';

import '../../../core/database/db_base.dart';

class TreatmentDoseDB extends DBBaseTable {
  TreatmentDoseDB._();
  static final TreatmentDoseDB instance = TreatmentDoseDB._();

  @override
  String get tableName => 'treatment_doses';

  static const sqlTable = '''
    CREATE TABLE IF NOT EXISTS treatment_doses (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      treatment_id INTEGER NOT NULL REFERENCES treatments(id) ON DELETE CASCADE,
      scheduled_at TEXT NOT NULL,
      status TEXT NOT NULL DEFAULT 'pending',
      taken_at TEXT)
  ''';

  static const sqlIndexes = [
    'CREATE UNIQUE INDEX IF NOT EXISTS idx_doses_treatment_time ON treatment_doses(treatment_id, scheduled_at)',
    'CREATE INDEX IF NOT EXISTS idx_doses_scheduled ON treatment_doses(scheduled_at)',
  ];

  Future<List<Map<String, dynamic>>> getByTreatment(int treatmentId) {
    return getRecords(
      where: 'treatment_id = ?',
      whereArgs: [treatmentId],
      orderBy: 'scheduled_at ASC',
    );
  }

  Future<List<Map<String, dynamic>>> getBetween(String fromIso, String toIso) async {
    final db = await getDatabase();
    return db.rawQuery('''
      SELECT d.*, t.medication, t.dose
      FROM treatment_doses d
      JOIN treatments t ON t.id = d.treatment_id
      WHERE d.scheduled_at >= ? AND d.scheduled_at < ?
      ORDER BY d.scheduled_at ASC
    ''', [fromIso, toIso]);
  }

  Future<void> insertMany(List<Map<String, dynamic>> doses) async {
    final db = await getDatabase();
    final batch = db.batch();
    for (final d in doses) {
      batch.insert(tableName, d, conflictAlgorithm: ConflictAlgorithm.ignore);
    }
    await batch.commit(noResult: true);
  }

  Future<int> setStatus(int id, String status) {
    return updateRecord(id, {
      'status': status,
      'taken_at': status == 'taken' ? DateTime.now().toIso8601String() : null,
    });
  }

  Future<int> markMissedBefore(String nowIso) async {
    final db = await getDatabase();
    return db.update(
      tableName,
      {'status': 'missed'},
      where: "status = 'pending' AND scheduled_at < ?",
      whereArgs: [nowIso],
    );
  }

  Future<int> deletePendingFrom(int treatmentId, String fromIso) async {
    final db = await getDatabase();
    return db.delete(
      tableName,
      where: "treatment_id = ? AND status = 'pending' AND scheduled_at >= ?",
      whereArgs: [treatmentId, fromIso],
    );
  }
}