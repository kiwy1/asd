import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

/// Локальна база задач на SQLite (пакет `sqflite`).
class TaskDatabase {
  Database? _db;

  static const String _dbName = 'tasks.db';
  static const String _tableTasks = 'tasks';

  /// Відкриває (або створює) БД і таблицю `tasks`, якщо її ще немає.
  Future<void> initDb() async {
    if (_db != null) return;

    final dir = await getDatabasesPath();
    final path = p.join(dir, _dbName);

    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_tableTasks (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            isDone INTEGER NOT NULL,
            createdAt TEXT NOT NULL
          )
        ''');
      },
    );
  }

  Database get _database {
    final db = _db;
    if (db == null) {
      throw StateError('Викличте initDb() перед роботою з базою.');
    }
    return db;
  }

  /// Нова задача: `isDone = 0`, `createdAt` — поточний час у ISO 8601.
  Future<int> addTask(String title) async {
    await initDb();
    return _database.insert(
      _tableTasks,
      {
        'title': title,
        'isDone': 0,
        'createdAt': DateTime.now().toIso8601String(),
      },
    );
  }

  /// Усі рядки таблиці `tasks` (поля як у сховищі).
  Future<List<Map<String, dynamic>>> getAllTasks() async {
    await initDb();
    return _database.query(_tableTasks, orderBy: 'id ASC');
  }

  /// Оновлює прапор виконання (`0` / `1` у SQLite).
  Future<void> toggleTask(int id, bool isDone) async {
    await initDb();
    await _database.update(
      _tableTasks,
      {'isDone': isDone ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// Видалення за первинним ключем.
  Future<void> deleteTask(int id) async {
    await initDb();
    await _database.delete(
      _tableTasks,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// Тільки невиконані задачі (`isDone = 0`).
  Future<List<Map<String, dynamic>>> getActiveTasks() async {
    await initDb();
    return _database.query(
      _tableTasks,
      where: 'isDone = ?',
      whereArgs: [0],
      orderBy: 'id ASC',
    );
  }
}
