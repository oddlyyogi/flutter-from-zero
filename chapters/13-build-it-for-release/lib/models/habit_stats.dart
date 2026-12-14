import 'habit.dart';

typedef HabitStats = ({int streak, int best});

HabitStats habitStats(Habit habit, DateTime today) {
  return (streak: habit.streak(today), best: habit.bestStreak);
}

Map<String, HabitStats> statsFor((List<Habit>, DateTime) input) {
  final (habits, today) = input;
  return {
    for (final habit in habits) habit.id: habitStats(habit, today),
  };
}
