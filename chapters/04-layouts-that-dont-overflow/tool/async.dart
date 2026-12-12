// ignore_for_file: avoid_print

Future<List<String>> loadHabits() async {
  await Future.delayed(const Duration(seconds: 1));
  return ['Read', 'Walk', 'Water'];
}

Stream<int> countdown(int from) async* {
  for (var i = from; i > 0; i--) {
    await Future.delayed(const Duration(milliseconds: 300));
    yield i;
  }
}

Future<void> main() async {
  print('Loading...');
  final habits = await loadHabits();
  print('Loaded $habits');

  await for (final n in countdown(3)) {
    print('$n...');
  }
  print('Go!');
}
