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
