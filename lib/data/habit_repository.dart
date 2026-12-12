import '../models/habit.dart';

abstract class HabitRepository {
  Future<List<Habit>> loadHabits();

  Future<void> saveHabit(Habit habit);
}
