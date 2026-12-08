import '../../../core/database/db_base.dart';

class ProfileDB extends DBBaseTable{
  ProfileDB._();
  static final ProfileDB instance = ProfileDB._();

  @override
  String get tableName => 'profiles';

  static const sqlTable = '''
    CREATE TABLE IF NOT EXISTS profiles (
      id INTEGER PRIMARY KEY CHECK (id = 1),
      name TEXT NOT NULL,
      birth_date TEXT,
      sex TEXT,
      blood_type TEXT,
      weight_kg REAL,
      height_cm REAL,
      allergies TEXT,
      emergency_contact TEXT,
      avatar_path TEXT,
      created_at TEXT NOT NULL)
  ''';

  Future<Map<String, dynamic>?> getProfile() => getRecord(1);

  Future<void> saveProfile(Map<String, dynamic> data) async {
    final db = await getDatabase();
    final existing = await getRecord(1);
    if (existing == null) {
      await db.insert(tableName, {
        ...data,
        'id': 1,
        'created_at': data['created_at'] ?? DateTime.now().toIso8601String(),
      });
    } else {
      final values = Map<String, dynamic>.from(data)
        ..remove('id')
        ..remove('created_at');
      await db.update(tableName, values, where: 'id = 1');
    }
  }
}