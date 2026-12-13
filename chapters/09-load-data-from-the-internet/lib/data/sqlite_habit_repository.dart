import 'package:sqflite/sqflite.dart';

import '../models/habit.dart';
import 'habit_repository.dart';
import 'sample_habits.dart';

class SqliteHabitRepository implements HabitRepository {
  SqliteHabitRepository(this._db);

  final Database _db;

  static Future<SqliteHabitRepository> open() async {
    final folder = await getDatabasesPath();
    final db = await openDatabase(
      '$folder/streaks.db',
      version: 2,
      onCreate: _create,
      onUpgrade: _upgrade,
    );
    return SqliteHabitRepository(db);
  }

  static Future<void> _create(Database db, int version) async {
    await db.execute('''
      CREATE TABLE habits(
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        emoji TEXT NOT NULL,
        created_at TEXT NOT NULL
      )''');
    await db.execute('''
      CREATE TABLE check_ins(
        habit_id TEXT NOT NULL,
        day TEXT NOT NULL,
        PRIMARY KEY (habit_id, day)
      )''');
    for (final habit in sampleHabits(DateTime.now())) {
      await _write(db, habit);
    }
  }

  static Future<void> _upgrade(
    Database db,
    int oldVersion,
    int newVersion,
  ) async {
    if (oldVersion < 2) {
      await db.execute(
        'ALTER TABLE habits ADD COLUMN created_at TEXT',
      );
      await db.update('habits', {
        'created_at': DateTime.now().toIso8601String(),
      });
    }
  }

  @override
  Future<List<Habit>> loadHabits() async {
    final habitRows = await _db.query(
      'habits',
      orderBy: 'created_at, rowid',
    );
    final checkInRows = await _db.query('check_ins');

    final daysByHabit = <String, Set<DateTime>>{};
    for (final row in checkInRows) {
      final id = row['habit_id'] as String;
      final day = DateTime.parse(row['day'] as String);
      daysByHabit.putIfAbsent(id, () => {}).add(day);
    }

    return [
      for (final row in habitRows)
        Habit(
          id: row['id'] as String,
          name: row['name'] as String,
          emoji: row['emoji'] as String,
          doneDays: daysByHabit[row['id']] ?? {},
        ),
    ];
  }

  @override
  Future<void> saveHabit(Habit habit) {
    return _db.transaction((txn) => _write(txn, habit));
  }

  static Future<void> _write(DatabaseExecutor db, Habit habit) async {
    await db.insert('habits', {
      'id': habit.id,
      'name': habit.name,
      'emoji': habit.emoji,
      'created_at': DateTime.now().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.ignore);
    await db.update(
      'habits',
      {'name': habit.name, 'emoji': habit.emoji},
      where: 'id = ?',
      whereArgs: [habit.id],
    );
    await db.delete(
      'check_ins',
      where: 'habit_id = ?',
      whereArgs: [habit.id],
    );
    for (final day in habit.doneDays) {
      await db.insert('check_ins', {
        'habit_id': habit.id,
        'day': dayKey(day),
      });
    }
  }
}

String dayKey(DateTime day) {
  final month = day.month.toString().padLeft(2, '0');
  final date = day.day.toString().padLeft(2, '0');
  return '${day.year}-$month-$date';
}
