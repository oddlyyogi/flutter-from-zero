import 'package:material_ui/material_ui.dart';

import '../../models/habit.dart';
import '../../models/habit_stats.dart';
import 'habit_tile.dart';

class HabitGrid extends StatelessWidget {
  const HabitGrid({
    super.key,
    required this.habits,
    required this.today,
    required this.statsOf,
    required this.onToggle,
    required this.onOpen,
    required this.columns,
  });

  final List<Habit> habits;
  final DateTime today;
  final HabitStats Function(Habit habit) statsOf;
  final ValueChanged<Habit> onToggle;
  final ValueChanged<Habit> onOpen;
  final int columns;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        mainAxisExtent: 88,
      ),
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
