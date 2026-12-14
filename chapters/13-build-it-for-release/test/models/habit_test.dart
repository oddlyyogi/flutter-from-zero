import 'package:flutter_test/flutter_test.dart';
import 'package:streaks/models/habit.dart';

void main() {
  final today = DateTime(2026, 12, 12);

  Habit habitDoneOn(List<int> daysAgo) => Habit(
    id: 'h',
    name: 'Habit',
    doneDays: {
      for (final n in daysAgo)
        DateTime(today.year, today.month, today.day - n),
    },
  );

  group('streak', () {
    test('is 0 for a new habit', () {
      expect(habitDoneOn([]).streak(today), 0);
    });

    test('counts days in a row ending today', () {
      expect(habitDoneOn([0, 1, 2]).streak(today), 3);
    });

    test('still counts from yesterday if today is open', () {
      expect(habitDoneOn([1, 2]).streak(today), 2);
    });

    test('stops at the first gap', () {
      expect(habitDoneOn([0, 1, 3, 4]).streak(today), 2);
    });

    test('works across a month boundary', () {
      final habit = Habit(
        id: 'h',
        name: 'Habit',
        doneDays: {DateTime(2026, 11, 30), DateTime(2026, 12, 1)},
      );
      expect(habit.streak(DateTime(2026, 12, 1)), 2);
    });

    test('ignores the time of day', () {
      final habit = habitDoneOn([0]);
      expect(habit.streak(DateTime(2026, 12, 12, 23, 59)), 1);
    });
  });

  test('toggled adds and removes a day', () {
    final done = habitDoneOn([]).toggled(today);
    expect(done.isDoneOn(today), isTrue);
    expect(done.toggled(today).isDoneOn(today), isFalse);
  });

  test('bestStreak finds the longest run', () {
    final habit = habitDoneOn([0, 1, 3, 4, 5, 6, 9]);
    expect(habit.bestStreak, 4);
    expect(habit.streak(today), 2);
  });
}
