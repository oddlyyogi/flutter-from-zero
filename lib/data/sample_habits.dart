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
    Habit(
      id: 'piano',
      name: 'Practice the piano for thirty minutes every evening',
      emoji: '🎹',
      doneDays: lastDays(5),
    ),
    Habit(
      id: 'journal',
      name: 'Write in my journal',
      emoji: '📝',
      doneDays: lastDays(2, skip: 1),
    ),
    const Habit(id: 'run', name: 'Run 5 km', emoji: '🏃'),
    Habit(
      id: 'sleep',
      name: 'In bed by 11 pm',
      emoji: '😴',
      doneDays: lastDays(7),
    ),
    Habit(
      id: 'spanish',
      name: 'Spanish lesson',
      emoji: '🇪🇸',
      doneDays: lastDays(21),
    ),
    const Habit(id: 'floss', name: 'Floss', emoji: '🦷'),
    Habit(
      id: 'plants',
      name: 'Water the plants',
      emoji: '🪴',
      doneDays: lastDays(4, skip: 1),
    ),
    Habit(
      id: 'call',
      name: 'Call a friend',
      emoji: '📞',
      doneDays: lastDays(1, skip: 1),
    ),
  ];
}
