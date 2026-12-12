// ignore_for_file: avoid_print

(String, int) best() => ('Read', 12);

({int current, int longest}) stats() => (current: 3, longest: 12);

String message(int streak) => switch (streak) {
  0 => 'Start today',
  1 => 'Good start',
  < 7 => 'Keep going',
  _ => 'On fire',
};

sealed class CheckIn {}

class Done extends CheckIn {
  Done(this.minutes);
  final int minutes;
}

class Skipped extends CheckIn {
  Skipped(this.reason);
  final String reason;
}

String show(CheckIn checkIn) => switch (checkIn) {
  Done(:final minutes) => 'Done in $minutes min',
  Skipped(:final reason) => 'Skipped: $reason',
};

void main() {
  final (name, days) = best();
  print('Best habit: $name with $days days');

  final s = stats();
  print('Current ${s.current}, longest ${s.longest}');

  for (final streak in [0, 1, 4, 30]) {
    print('$streak -> ${message(streak)}');
  }

  print(show(Done(20)));
  print(show(Skipped('rain')));
}
