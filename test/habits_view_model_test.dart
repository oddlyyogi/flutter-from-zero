import 'package:flutter_test/flutter_test.dart';
import 'package:streaks/data/in_memory_habit_repository.dart';
import 'package:streaks/models/habit.dart';
import 'package:streaks/ui/habits_view_model.dart';

import 'fake_settings_repository.dart';

void main() {
  final today = DateTime(2026, 12, 12);

  HabitsViewModel createViewModel(List<Habit> habits) {
    return HabitsViewModel(
      repository: InMemoryHabitRepository(habits),
      settings: FakeSettingsRepository(),
      clock: () => today,
    );
  }

  test('load fills the habit list', () async {
    final viewModel = createViewModel([
      const Habit(id: 'read', name: 'Read'),
    ]);
    expect(viewModel.habits, isEmpty);

    await viewModel.load();

    expect(viewModel.habits.single.name, 'Read');
    expect(viewModel.isLoading, isFalse);
  });

  test('toggleToday marks today done and notifies', () async {
    final viewModel = createViewModel([
      const Habit(id: 'read', name: 'Read'),
    ]);
    await viewModel.load();
    var notified = 0;
    viewModel.addListener(() => notified++);

    await viewModel.toggleToday(viewModel.habits.single);

    expect(viewModel.habits.single.isDoneOn(today), isTrue);
    expect(viewModel.habits.single.streak(today), 1);
    expect(notified, 1);
  });

  test('validateName rejects empty and duplicate names', () async {
    final viewModel = createViewModel([
      const Habit(id: 'read', name: 'Read'),
    ]);
    await viewModel.load();

    expect(viewModel.validateName('  '), 'Please enter a name');
    expect(
      viewModel.validateName('read'),
      'You already have this habit',
    );
    expect(viewModel.validateName('Walk'), isNull);
  });
}
