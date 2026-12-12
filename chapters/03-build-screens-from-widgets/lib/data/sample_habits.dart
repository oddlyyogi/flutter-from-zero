import '../models/habit.dart';

List<Habit> sampleHabits(DateTime today) {
  Set<DateTime> lastDays(int count, {int skip = 0}) => {
    for (var i = skip; i < skip + count; i++)
      DateTime(today.year, today.month, today.day - i),
  };

  return [
    Habit(
      id: 'read',
      name: 'Read 10 pages',
      emoji: '📚',
      doneDays: lastDays(3),
    ),
    Habit(
      id: 'walk',
      name: 'Walk 20 minutes',
      emoji: '🚶',
      doneDays: lastDays(12, skip: 1),
    ),
    Habit(
      id: 'water',
      name: 'Drink water',
      emoji: '💧',
      doneDays: lastDays(1),
    ),
    const Habit(id: 'stretch', name: 'Stretch', emoji: '🧘'),
  ];
}
