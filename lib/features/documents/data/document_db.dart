import '../../../core/database/db_base.dart';

class DocumentDB extends DBBaseTable {
  DocumentDB._();
  static final DocumentDB instance = DocumentDB._();

  @override
  String get tableName => 'documents';

  static const sqlTable = '''
    CREATE TABLE IF NOT EXISTS documents (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      condition_id INTEGER REFERENCES conditions(id) ON DELETE SET NULL,
      visit_id INTEGER REFERENCES visits(id) ON DELETE SET NULL,
      title TEXT NOT NULL,
      document_date TEXT,
      notes TEXT,
      file_name TEXT NOT NULL,
      file_path TEXT NOT NULL,
      mime_type TEXT,
      file_size INTEGER,
      created_at TEXT NOT NULL)
  ''';

  Future<List<Map<String, dynamic>>> getByCondition(int conditionId) {
    return getRecords(
      where: 'condition_id = ?',
      whereArgs: [conditionId],
      orderBy: 'document_date DESC, id DESC',
    );
  }

  Future<List<Map<String, dynamic>>> getByVisit(int visitId) {
    return getRecords(where: 'visit_id = ?', whereArgs: [visitId]);
  }
}