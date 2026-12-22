import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  AppDatabase._();
  static final AppDatabase instance = AppDatabase._();
  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    final dir = await getApplicationDocumentsDirectory();
    _db = await openDatabase(
      p.join(dir.path, 'speakup_personal.db'),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE voice_sessions (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            duration_seconds REAL NOT NULL,
            rms_db REAL NOT NULL,
            estimated_pitch_hz REAL,
            speaking_level TEXT NOT NULL,
            clarity_indicator TEXT NOT NULL,
            notes TEXT NOT NULL,
            created_at TEXT NOT NULL,
            audio_path TEXT NOT NULL
          )
        ''');
      },
    );
    return _db!;
  }

  Future<int> saveReport(Map<String, Object?> values) async =>
      (await database).insert('voice_sessions', values);

  Future<List<Map<String, Object?>>> getReports() async =>
      (await database).query('voice_sessions', orderBy: 'created_at DESC');

  Future<void> deleteReport(int id) async =>
      (await database).delete('voice_sessions', where: 'id = ?', whereArgs: [id]);

  Future<void> clearReports() async => (await database).delete('voice_sessions');
}
