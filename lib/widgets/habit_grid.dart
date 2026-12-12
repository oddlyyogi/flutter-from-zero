import 'package:material_ui/material_ui.dart';

import '../models/habit.dart';
import 'habit_tile.dart';

class HabitGrid extends StatelessWidget {
  const HabitGrid({
    super.key,
    required this.habits,
    required this.today,
    required this.columns,
  });

  final List<Habit> habits;
  final DateTime today;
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
        return HabitTile(habit: habits[index], today: today);
      },
    );
  }
}
