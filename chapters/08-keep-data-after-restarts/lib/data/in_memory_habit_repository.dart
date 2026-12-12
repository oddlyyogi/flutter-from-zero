import '../models/habit.dart';
import 'habit_repository.dart';

class InMemoryHabitRepository implements HabitRepository {
  InMemoryHabitRepository([List<Habit> habits = const []])
    : _habits = [...habits];

  final List<Habit> _habits;

  @override
  Future<List<Habit>> loadHabits() async => [..._habits];

  @override
  Future<void> saveHabit(Habit habit) async {
    final index = _habits.indexWhere((h) => h.id == habit.id);
    if (index == -1) {
      _habits.add(habit);
    } else {
      _habits[index] = habit;
    }
  }
}
