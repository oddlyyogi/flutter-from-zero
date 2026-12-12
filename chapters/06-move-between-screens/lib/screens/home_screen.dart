import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../data/habit_store.dart';
import '../models/habit.dart';
import '../widgets/habit_grid.dart';
import '../widgets/habit_list.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> _openAdd(BuildContext context) async {
    final habit = await context.push<Habit>('/add');
    if (habit == null || !context.mounted) {
      return;
    }
    addHabit(habit);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Added ${habit.name}')));
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();

    void toggle(Habit habit) => toggleHabit(habit.id, today);
    void open(Habit habit) => context.go('/habit/${habit.id}');

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Streaks'),
      ),
      body: SafeArea(
        child: ValueListenableBuilder(
          valueListenable: habitsNotifier,
          builder: (context, habits, _) => LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              if (width < 600) {
                return HabitList(
                  habits: habits,
                  today: today,
                  onToggle: toggle,
                  onOpen: open,
                );
              }
              return HabitGrid(
                habits: habits,
                today: today,
                columns: width < 900 ? 2 : 3,
                onToggle: toggle,
                onOpen: open,
              );
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openAdd(context),
        tooltip: 'Add habit',
        child: const Icon(Icons.add),
      ),
    );
  }
}
