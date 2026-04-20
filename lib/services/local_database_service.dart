import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class LocalDatabaseService {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  static Future<Database> _initDb() async {
    final dir = await getApplicationDocumentsDirectory();
    final path = join(dir.path, 'calora_ai.db');

    return openDatabase(path, version: 1, onCreate: _onCreate);
  }

  static Future<void> _onCreate(Database db, int version) async {
    // Cached meals for offline viewing and quick load
    await db.execute('''
      CREATE TABLE cached_meals (
        id TEXT PRIMARY KEY,
        user_id TEXT NOT NULL,
        meal_type TEXT NOT NULL,
        meal_date TEXT NOT NULL,
        photo_url TEXT,
        meal_name TEXT,
        total_calories INTEGER DEFAULT 0,
        total_protein REAL DEFAULT 0,
        total_carbs REAL DEFAULT 0,
        total_fat REAL DEFAULT 0,
        health_score INTEGER DEFAULT 8,
        tip TEXT,
        proverb_key TEXT,
        items_json TEXT,
        created_at TEXT NOT NULL,
        synced INTEGER DEFAULT 1
      )
    ''');

    // Cached water logs
    await db.execute('''
      CREATE TABLE cached_water_logs (
        id TEXT PRIMARY KEY,
        user_id TEXT NOT NULL,
        log_date TEXT NOT NULL,
        glasses INTEGER DEFAULT 0,
        target INTEGER DEFAULT 8,
        updated_at TEXT NOT NULL,
        synced INTEGER DEFAULT 1
      )
    ''');

    // Cached workout sessions
    await db.execute('''
      CREATE TABLE cached_workout_sessions (
        id TEXT PRIMARY KEY,
        user_id TEXT NOT NULL,
        template_id TEXT,
        started_at TEXT NOT NULL,
        finished_at TEXT,
        total_volume REAL DEFAULT 0,
        total_sets INTEGER DEFAULT 0,
        notes TEXT,
        sets_json TEXT,
        synced INTEGER DEFAULT 1
      )
    ''');

    // Cached exercise library (fully offline)
    await db.execute('''
      CREATE TABLE cached_exercises (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        name_en TEXT,
        category TEXT,
        equipment TEXT,
        muscles_primary TEXT,
        muscles_secondary TEXT,
        instructions TEXT,
        instructions_en TEXT,
        tips TEXT,
        common_mistakes TEXT,
        is_custom INTEGER DEFAULT 0
      )
    ''');

    // Sync queue for offline actions
    await db.execute('''
      CREATE TABLE sync_queue (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        table_name TEXT NOT NULL,
        record_id TEXT NOT NULL,
        action TEXT NOT NULL,
        payload TEXT NOT NULL,
        created_at TEXT NOT NULL,
        retry_count INTEGER DEFAULT 0
      )
    ''');

    // Cached user profile
    await db.execute('''
      CREATE TABLE cached_profile (
        user_id TEXT PRIMARY KEY,
        data_json TEXT NOT NULL,
        updated_at TEXT NOT NULL
      )
    ''');

    // Food cache for barcode products
    await db.execute('''
      CREATE TABLE food_cache (
        barcode TEXT PRIMARY KEY,
        product_json TEXT NOT NULL,
        cached_at TEXT NOT NULL
      )
    ''');

    // Indexes
    await db.execute(
      'CREATE INDEX idx_meals_date ON cached_meals(user_id, meal_date)',
    );
    await db.execute(
      'CREATE INDEX idx_water_date ON cached_water_logs(user_id, log_date)',
    );
    await db.execute('CREATE INDEX idx_sync_queue ON sync_queue(created_at)');
    await db.execute(
      'CREATE INDEX idx_exercises_name ON cached_exercises(name)',
    );
  }

  // ── Meals ──

  static Future<void> cacheMeals(List<Map<String, dynamic>> meals) async {
    final db = await database;
    final batch = db.batch();
    for (final meal in meals) {
      batch.insert(
        'cached_meals',
        meal,
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
    await batch.commit(noResult: true);
  }

  static Future<List<Map<String, dynamic>>> getCachedMeals(
    String userId,
    String date,
  ) async {
    final db = await database;
    return db.query(
      'cached_meals',
      where: 'user_id = ? AND meal_date = ?',
      whereArgs: [userId, date],
      orderBy: 'created_at DESC',
    );
  }

  static Future<void> insertOfflineMeal(Map<String, dynamic> meal) async {
    final db = await database;
    meal['synced'] = 0;
    await db.insert(
      'cached_meals',
      meal,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );

    // Add to sync queue
    await db.insert('sync_queue', {
      'table_name': 'meals',
      'record_id': meal['id'],
      'action': 'insert',
      'payload': meal.toString(),
      'created_at': DateTime.now().toUtc().toIso8601String(),
    });
  }

  // ── Water ──

  static Future<void> cacheWaterLog(Map<String, dynamic> log) async {
    final db = await database;
    await db.insert(
      'cached_water_logs',
      log,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  static Future<Map<String, dynamic>?> getCachedWaterLog(
    String userId,
    String date,
  ) async {
    final db = await database;
    final results = await db.query(
      'cached_water_logs',
      where: 'user_id = ? AND log_date = ?',
      whereArgs: [userId, date],
      limit: 1,
    );
    return results.isEmpty ? null : results.first;
  }

  static Future<void> updateWaterOffline(
    String userId,
    String date,
    int glasses,
  ) async {
    final db = await database;
    final now = DateTime.now().toUtc().toIso8601String();

    await db.insert('cached_water_logs', {
      'id': '${userId}_$date',
      'user_id': userId,
      'log_date': date,
      'glasses': glasses,
      'updated_at': now,
      'synced': 0,
    }, conflictAlgorithm: ConflictAlgorithm.replace);

    await db.insert('sync_queue', {
      'table_name': 'water_logs',
      'record_id': '${userId}_$date',
      'action': 'upsert',
      'payload': '{"glasses": $glasses, "log_date": "$date"}',
      'created_at': now,
    });
  }

  // ── Exercises ──

  static Future<void> cacheExercises(
    List<Map<String, dynamic>> exercises,
  ) async {
    final db = await database;
    final batch = db.batch();
    for (final ex in exercises) {
      batch.insert(
        'cached_exercises',
        ex,
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
    await batch.commit(noResult: true);
  }

  static Future<List<Map<String, dynamic>>> getCachedExercises() async {
    final db = await database;
    return db.query('cached_exercises', orderBy: 'name');
  }

  // ── Food Cache (barcode) ──

  static Future<void> cacheBarcodeProduct(
    String barcode,
    String productJson,
  ) async {
    final db = await database;
    await db.insert('food_cache', {
      'barcode': barcode,
      'product_json': productJson,
      'cached_at': DateTime.now().toUtc().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  static Future<String?> getCachedBarcodeProduct(String barcode) async {
    final db = await database;
    final results = await db.query(
      'food_cache',
      where: 'barcode = ?',
      whereArgs: [barcode],
      limit: 1,
    );
    if (results.isEmpty) return null;

    // Check if cache is older than 30 days
    final cachedAt = DateTime.parse(results.first['cached_at'] as String);
    if (DateTime.now().toUtc().difference(cachedAt).inDays > 30) {
      await db.delete('food_cache', where: 'barcode = ?', whereArgs: [barcode]);
      return null;
    }

    return results.first['product_json'] as String?;
  }

  // ── Profile ──

  static Future<void> cacheProfile(String userId, String dataJson) async {
    final db = await database;
    await db.insert('cached_profile', {
      'user_id': userId,
      'data_json': dataJson,
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  static Future<String?> getCachedProfile(String userId) async {
    final db = await database;
    final results = await db.query(
      'cached_profile',
      where: 'user_id = ?',
      whereArgs: [userId],
      limit: 1,
    );
    return results.isEmpty ? null : results.first['data_json'] as String?;
  }

  // ── Sync Queue ──

  static Future<List<Map<String, dynamic>>> getPendingSyncItems() async {
    final db = await database;
    return db.query(
      'sync_queue',
      where: 'retry_count < 5',
      orderBy: 'created_at ASC',
      limit: 50,
    );
  }

  static Future<void> removeSyncItem(int id) async {
    final db = await database;
    await db.delete('sync_queue', where: 'id = ?', whereArgs: [id]);
  }

  static Future<void> incrementRetry(int id) async {
    final db = await database;
    await db.rawUpdate(
      'UPDATE sync_queue SET retry_count = retry_count + 1 WHERE id = ?',
      [id],
    );
  }

  static Future<void> markMealsSynced(List<String> ids) async {
    final db = await database;
    final batch = db.batch();
    for (final id in ids) {
      batch.update(
        'cached_meals',
        {'synced': 1},
        where: 'id = ?',
        whereArgs: [id],
      );
    }
    await batch.commit(noResult: true);
  }

  // ── Cleanup ──

  static Future<void> clearAllData() async {
    final db = await database;
    await db.delete('cached_meals');
    await db.delete('cached_water_logs');
    await db.delete('cached_workout_sessions');
    await db.delete('cached_profile');
    await db.delete('sync_queue');
    // Keep food_cache and cached_exercises - they're app-wide
  }
}
