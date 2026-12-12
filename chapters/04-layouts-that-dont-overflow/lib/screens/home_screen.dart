import 'package:material_ui/material_ui.dart';

import '../data/sample_habits.dart';
import '../widgets/habit_grid.dart';
import '../widgets/habit_list.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final habits = sampleHabits(today);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Streaks'),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            if (width < 600) {
              return HabitList(habits: habits, today: today);
            }
            return HabitGrid(
              habits: habits,
              today: today,
              columns: width < 900 ? 2 : 3,
            );
          },
        ),
      ),
    );
  }
}
