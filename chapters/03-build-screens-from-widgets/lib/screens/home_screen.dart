import 'package:material_ui/material_ui.dart';

import '../data/sample_habits.dart';
import '../widgets/habit_tile.dart';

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
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            for (final habit in habits)
              HabitTile(habit: habit, today: today),
          ],
        ),
      ),
    );
  }
}
