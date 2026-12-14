import 'dart:math';

class Habit {
  const Habit({
    required this.id,
    required this.name,
    this.emoji = '✅',
    this.doneDays = const {},
  });

  final String id;
  final String name;
  final String emoji;
  final Set<DateTime> doneDays;

  bool isDoneOn(DateTime day) => doneDays.contains(dateOnly(day));

  int streak(DateTime today) {
    var day = dateOnly(today);
    if (!isDoneOn(day)) {
      day = previousDay(day);
    }
    var count = 0;
    while (isDoneOn(day)) {
      count++;
      day = previousDay(day);
    }
    return count;
  }

  int get bestStreak {
    final days = [for (final day in doneDays) dayNumber(day)]..sort();
    var best = 0;
    var run = 0;
    for (var i = 0; i < days.length; i++) {
      final continues = i > 0 && days[i] == days[i - 1] + 1;
      run = continues ? run + 1 : 1;
      best = max(best, run);
    }
    return best;
  }

  Habit toggled(DateTime day) {
    final date = dateOnly(day);
    final days = {...doneDays};
    if (!days.remove(date)) {
      days.add(date);
    }
    return Habit(id: id, name: name, emoji: emoji, doneDays: days);
  }

  @override
  String toString() => 'Habit($id, $name, ${doneDays.length} days)';
}

DateTime dateOnly(DateTime time) =>
    DateTime(time.year, time.month, time.day);

DateTime previousDay(DateTime day) =>
    DateTime(day.year, day.month, day.day - 1);

int dayNumber(DateTime day) {
  final utc = DateTime.utc(day.year, day.month, day.day);
  return utc.millisecondsSinceEpoch ~/ Duration.millisecondsPerDay;
}
