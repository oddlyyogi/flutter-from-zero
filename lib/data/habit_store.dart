import 'package:flutter/foundation.dart';

import '../models/habit.dart';
import 'sample_habits.dart';

final habitsNotifier = ValueNotifier<List<Habit>>(
  sampleHabits(DateTime.now()),
);

Habit? findHabit(String id) {
  for (final habit in habitsNotifier.value) {
    if (habit.id == id) {
      return habit;
    }
  }
  return null;
}

void toggleHabit(String id, DateTime day) {
  habitsNotifier.value = [
    for (final h in habitsNotifier.value)
      h.id == id ? h.toggled(day) : h,
  ];
}

void addHabit(Habit habit) {
  habitsNotifier.value = [...habitsNotifier.value, habit];
}
