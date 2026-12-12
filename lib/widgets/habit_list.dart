import 'package:material_ui/material_ui.dart';

import '../models/habit.dart';
import 'habit_tile.dart';

class HabitList extends StatelessWidget {
  const HabitList({
    super.key,
    required this.habits,
    required this.today,
  });

  final List<Habit> habits;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: habits.length,
      itemBuilder: (context, index) {
        return HabitTile(habit: habits[index], today: today);
      },
    );
  }
}
