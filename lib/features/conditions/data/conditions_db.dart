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

  Future<List<String>> deleteFolderAndRecords(int conditionId) async {
    final db = await getDatabase();
    return db.transaction((transaction) async {
      final condition = await transaction.query(
        tableName,
        columns: ['id'],
        where: 'id = ?',
        whereArgs: [conditionId],
        limit: 1,
      );
      if (condition.isEmpty) {
        throw StateError('The folder no longer exists.');
      }

      const relatedDocuments =
          'condition_id = ? OR visit_id IN '
          '(SELECT id FROM visits WHERE condition_id = ?)';
      final documentRows = await transaction.query(
        'documents',
        columns: ['file_path'],
        where: relatedDocuments,
        whereArgs: [conditionId, conditionId],
      );
      final filePaths = documentRows
          .map((row) => row['file_path'] as String?)
          .whereType<String>()
          .where((path) => path.isNotEmpty)
          .toList();

      await transaction.delete(
        'documents',
        where: relatedDocuments,
        whereArgs: [conditionId, conditionId],
      );
      await transaction.delete(
        'visits',
        where: 'condition_id = ?',
        whereArgs: [conditionId],
      );
      await transaction.delete(
        'appointments',
        where: 'condition_id = ?',
        whereArgs: [conditionId],
      );
      await transaction.delete(
        'treatment_doses',
        where: 'treatment_id IN (SELECT id FROM treatments WHERE condition_id = ?)',
        whereArgs: [conditionId],
      );
      await transaction.delete(
        'treatments',
        where: 'condition_id = ?',
        whereArgs: [conditionId],
      );
      await transaction.delete(
        tableName,
        where: 'id = ?',
        whereArgs: [conditionId],
      );
      return filePaths;
    });
  }

  Future<int?> findIdByTitle(String title) async {
    final rows = await getRecords(
      where: 'LOWER(title) = ?',
      whereArgs: [title.toLowerCase()],
    );
    return rows.isEmpty ? null : rows.first['id'] as int;
  }

  Future<int> createFolder({
    required String title,
    String? icon,
    DateTime? followedSince,
  }) {
    return insertRecord({
      'title': title,
      'icon': icon,
      'followed_since': followedSince?.toIso8601String(),
      'created_at': DateTime.now().toIso8601String(),
    });
  }

  Future<int?> findOrCreateId(String title) async {
    final name = title.trim();
    if (name.isEmpty) return null;
    return await findIdByTitle(name) ?? await createFolder(title: name);
  }
}
