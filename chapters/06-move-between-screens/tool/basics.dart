// ignore_for_file: avoid_print

void main() {
  var name = 'Read 10 pages';
  final emoji = '📚';
  const daysInWeek = 7;
  int streak = 3;
  double progress = streak / daysInWeek;
  bool doneToday = true;

  print('$emoji $name');
  print('Streak: $streak of $daysInWeek days');
  print('Progress: ${(progress * 100).round()}%');
  print('Done today? $doneToday');

  name = 'Read 20 pages';
  print(name.toUpperCase());

  String? note = findNote('Walk');
  print(note?.length);
  print(note ?? 'no note yet');
  final readNote = findNote('Read')!;
  print(readNote.length);

  late final String greeting;
  greeting = 'Hello, $name!';
  print(greeting);

  print(describe('Walk', minutes: 30));
  print(describe('Stretch', minutes: 5, emoji: '🧘'));
  print(twice(21));
}

String describe(
  String name, {
  required int minutes,
  String emoji = '✅',
}) {
  return '$emoji $name for $minutes min';
}

String? findNote(String habit) {
  if (habit == 'Read') return 'Before bed';
  return null;
}

int twice(int value) => value * 2;
