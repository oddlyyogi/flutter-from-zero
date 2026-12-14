import 'package:flutter_test/flutter_test.dart';
import 'package:streaks/data/in_memory_habit_repository.dart';
import 'package:streaks/models/sort_order.dart';
import 'package:streaks/models/habit.dart';
import 'package:streaks/ui/habits_view_model.dart';

import '../fakes.dart';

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

  test('sorts by name and remembers the choice', () async {
    final settings = FakeSettingsRepository();
    final viewModel = HabitsViewModel(
      repository: InMemoryHabitRepository([
        const Habit(id: 'w', name: 'Walk'),
        const Habit(id: 'r', name: 'read'),
      ]),
      settings: settings,
      clock: () => today,
    );
    await viewModel.load();

    await viewModel.setSortOrder(SortOrder.name);

    expect(viewModel.habits.map((h) => h.name), ['read', 'Walk']);
    expect(settings.saved, SortOrder.name);
  });
}
