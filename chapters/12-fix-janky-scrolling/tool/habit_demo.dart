// ignore_for_file: avoid_print

import 'package:streaks/models/habit.dart';

void main() {
  final today = DateTime(2026, 12, 12);
  final habit = Habit(
    id: 'read',
    name: 'Read 10 pages',
    emoji: '📚',
    doneDays: {
      DateTime(2026, 12, 12),
      DateTime(2026, 12, 11),
      DateTime(2026, 12, 10),
      DateTime(2026, 12, 8),
    },
  );
  print(habit);
  print('Streak: ${habit.streak(today)}');
  print('Done today? ${habit.isDoneOn(today)}');
}
