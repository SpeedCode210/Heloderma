import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../../features/appointments/data/appointment_db.dart';
import '../../features/conditions/data/conditions_db.dart';
import '../../features/documents/data/document_db.dart';
import '../../features/profile/data/profile_db.dart';
import '../../features/treatments/data/treatment_db.dart';
import '../../features/treatments/data/treatment_dose_db.dart';
import '../../features/visits/data/visit_db.dart';

class DBHelper {
  static const _databaseName = 'HELODERMA.db';
  static const _databaseVersion = 1;

  static Future<Database>? _database;

  static const List<String> sqlTables = [
    ProfileDB.sqlTable,
    ConditionDB.sqlTable,
    TreatmentDB.sqlTable,
    TreatmentDoseDB.sqlTable,
    AppointmentDB.sqlTable,
    VisitDB.sqlTable,
    DocumentDB.sqlTable,
  ];

  static const List<String> sqlIndexes = [
    ...TreatmentDoseDB.sqlIndexes,
    ...AppointmentDB.sqlIndexes,
    ...VisitDB.sqlIndexes,
  ];

  static Future<Database> getDatabase() => _database ??= _open();

  static Future<Database> _open() async {
    final path = join(await getDatabasesPath(), _databaseName);
    return openDatabase(
      path,
      version: _databaseVersion,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: (db, version) async {
        for (final sql in sqlTables) {
          await db.execute(sql);
        }
        for (final sql in sqlIndexes) {
          await db.execute(sql);
        }
      },
    );
  }

  static Future<void> close() async {
    final db = await _database;
    await db?.close();
    _database = null;
  }
}
