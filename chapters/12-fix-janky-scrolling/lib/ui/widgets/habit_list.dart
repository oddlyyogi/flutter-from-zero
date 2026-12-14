import 'package:material_ui/material_ui.dart';

import '../../models/habit.dart';
import '../../models/habit_stats.dart';
import 'habit_tile.dart';

class HabitList extends StatelessWidget {
  const HabitList({
    super.key,
    required this.habits,
    required this.today,
    required this.statsOf,
    required this.onToggle,
    required this.onOpen,
  });

  final List<Habit> habits;
  final DateTime today;
  final HabitStats Function(Habit habit) statsOf;
  final ValueChanged<Habit> onToggle;
  final ValueChanged<Habit> onOpen;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: habits.length,
      itemBuilder: (context, index) {
        final habit = habits[index];
        return HabitTile(
          key: ValueKey(habit.id),
          habit: habit,
          today: today,
          stats: statsOf(habit),
          onToggle: () => onToggle(habit),
          onTap: () => onOpen(habit),
        );
      },
    );
  }
}
