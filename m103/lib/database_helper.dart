import 'dart:async';

import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

const int kDbVersion1 = 1;
const int kDbVersion2 = 2;
const int kDbVersion3 = 3;
const int kDbVersion4 = 4;

const int kLatestDbVersion = kDbVersion4;
const String kDbName = 'app_database.sqlite';

typedef MigrationLogger = void Function(String message);

class DatabaseHelper {
  DatabaseHelper._internal();

  static final DatabaseHelper instance = DatabaseHelper._internal();

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _openDatabase();
    return _db!;
  }

  Future<Database> _openDatabase({MigrationLogger? logger}) async {
    final databasesPath = await getDatabasesPath();
    final path = p.join(databasesPath, kDbName);

    logger?.call('Opening database at $path');

    return openDatabase(
      path,
      version: kLatestDbVersion,
      onCreate: (db, version) async {
        logger?.call('onCreate: creating schema up to v$kLatestDbVersion');
        await _runMigrations(
          db: db,
          fromVersion: 0,
          toVersion: kLatestDbVersion,
          logger: logger,
        );
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        logger?.call('onUpgrade: from v$oldVersion to v$newVersion');
        await _runMigrations(
          db: db,
          fromVersion: oldVersion,
          toVersion: newVersion,
          logger: logger,
        );
      },
    );
  }

  Future<void> migrateToLatest({MigrationLogger? logger}) async {
    _db = await _openDatabase(logger: logger);
    final v = await getCurrentVersion();
    logger?.call('Migration finished. Current DB version: $v');
  }

  Future<int> getCurrentVersion() async {
    final db = await database;
    return db.getVersion();
  }

  Future<bool> verifyIntegrity({MigrationLogger? logger}) async {
    final db = await database;

    try {
      await db.rawQuery('SELECT id, name, email, phone FROM users LIMIT 0');
      await db.rawQuery(
          'SELECT userId, theme, language FROM preferences LIMIT 0');
      logger?.call('Integrity check passed.');
      return true;
    } catch (e) {
      logger?.call('Integrity check failed: $e');
      return false;
    }
  }

  Future<void> insertSampleData({MigrationLogger? logger}) async {
    final db = await database;
    logger?.call('Inserting sample user and preferences...');
    final userId = await db.insert('users', {
      'name': 'Alice',
      'email': 'alice@example.com',
      'phone': '+380000000000',
    });
    await db.insert('preferences', {
      'userId': userId,
      'theme': 'light',
      'language': 'uk',
    });
    logger?.call('Sample data inserted for userId=$userId');
  }

  Future<List<Map<String, Object?>>> getAllUsers() async {
    final db = await database;
    return db.query('users');
  }

  Future<void> _runMigrations({
    required Database db,
    required int fromVersion,
    required int toVersion,
    MigrationLogger? logger,
  }) async {
    if (fromVersion >= toVersion) {
      return;
    }

    await db.transaction((txn) async {
      try {
        var current = fromVersion;

        while (current < toVersion) {
          final next = current + 1;
          logger?.call('Applying migration v$current -> v$next');

          switch (next) {
            case kDbVersion1:
              await _migrateToV1(txn, logger);
              break;
            case kDbVersion2:
              await _migrateToV2(txn, logger);
              break;
            case kDbVersion3:
              await _migrateToV3(txn, logger);
              break;
            case kDbVersion4:
              await _migrateToV4(txn, logger);
              break;
            default:
              throw Exception('Unknown migration target version: $next');
          }

          current = next;
        }

        logger?.call('All migrations up to v$toVersion applied successfully.');
      } catch (e) {
        logger?.call('Migration error, rolling back: $e');
        rethrow;
      }
    });
  }
}

Future<void> _migrateToV1(DatabaseExecutor db, MigrationLogger? logger) async {
  logger?.call('Creating version 1 schema (table users)...');
  await db.execute('''
    CREATE TABLE users (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT,
      email TEXT
    )
  ''');
}

Future<void> _migrateToV2(DatabaseExecutor db, MigrationLogger? logger) async {
  logger?.call('Migrating to version 2 (add phone column)...');
  await db.execute('ALTER TABLE users ADD COLUMN phone TEXT');
}

Future<void> _migrateToV3(DatabaseExecutor db, MigrationLogger? logger) async {
  logger?.call('Migrating to version 3 (create preferences table)...');
  await db.execute('''
    CREATE TABLE preferences (
      userId INTEGER,
      theme TEXT,
      language TEXT
    )
  ''');
}

Future<void> _migrateToV4(DatabaseExecutor db, MigrationLogger? logger) async {
  logger?.call('Migrating to version 4 (add indexes)...');
  await db.execute('CREATE INDEX IF NOT EXISTS idx_users_email ON users(email)');
}


