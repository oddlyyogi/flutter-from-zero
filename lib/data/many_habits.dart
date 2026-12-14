import '../models/habit.dart';

const _emojis = ['📚', '🚶', '💧', '🧘', '🏃', '🎹', '😴', '📝'];

List<Habit> manyHabits(int count) {
  final now = DateTime.now();
  final days = [
    for (var d = 0; d < 400; d++)
      DateTime(now.year, now.month, now.day - d),
  ];
  return [
    for (var i = 0; i < count; i++)
      Habit(
        id: 'seed-$i',
        name: 'Habit number ${i + 1}',
        emoji: _emojis[i % _emojis.length],
        doneDays: {
          for (var d = 0; d < days.length; d++)
            if (d < i % 200 || d % 7 != 3) days[d],
        },
      ),
  ];
}
