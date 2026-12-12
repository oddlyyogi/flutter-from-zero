// ignore_for_file: avoid_print

class Goal {
  const Goal(this.name, this.days);

  const Goal.week(this.name) : days = 7;

  final String name;
  final int days;

  bool get isLong => days > 30;
}

enum Frequency {
  daily('every day', 7),
  weekdays('Monday to Friday', 5),
  weekly('once a week', 1);

  const Frequency(this.label, this.timesPerWeek);

  final String label;
  final int timesPerWeek;
}

void main() {
  const read = Goal('Read', 100);
  const walk = Goal.week('Walk');
  print('${read.name}: ${read.days} days, long? ${read.isLong}');
  print('${walk.name}: ${walk.days} days, long? ${walk.isLong}');

  for (final f in Frequency.values) {
    print('${f.name}: ${f.label} (${f.timesPerWeek}x)');
  }

  final names = ['Read', 'Walk', 'Water'];
  final emojis = {'Read': '📚', 'Walk': '🚶', 'Water': '💧'};
  final done = <String>{};
  done.add('Read');
  done.add('Read');
  done.add('Water');
  print(names);
  print(emojis['Walk']);
  print(done);

  final now = DateTime.now();
  final isWeekend = now.weekday >= DateTime.saturday;
  final visible = [
    for (final n in names) '${emojis[n]} $n',
    if (isWeekend) '🧘 Stretch',
  ];
  print(visible);
}
