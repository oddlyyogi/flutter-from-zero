import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:streaks/data/in_memory_habit_repository.dart';
import 'package:streaks/data/settings_repository.dart';
import 'package:streaks/main.dart';
import 'package:streaks/models/habit.dart';
import 'package:streaks/models/sort_order.dart';
import 'package:streaks/ui/habits_view_model.dart';

class FakeSettingsRepository implements SettingsRepository {
  SortOrder saved = SortOrder.added;

  @override
  Future<SortOrder> loadSortOrder() async => saved;

  @override
  Future<void> saveSortOrder(SortOrder order) async {
    saved = order;
  }
}

Widget appWith(List<Habit> habits) {
  return ChangeNotifierProvider(
    create: (_) => HabitsViewModel(
      repository: InMemoryHabitRepository(habits),
      settings: FakeSettingsRepository(),
    )..load(),
    child: const StreaksApp(),
  );
}
