import 'package:material_ui/material_ui.dart';

import '../data/sample_habits.dart';
import '../models/habit.dart';
import '../widgets/add_habit_sheet.dart';
import '../widgets/habit_grid.dart';
import '../widgets/habit_list.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final today = DateTime.now();
  late List<Habit> habits = sampleHabits(today);

  void _toggle(Habit habit) {
    setState(() {
      habits = [
        for (final h in habits)
          h.id == habit.id ? h.toggled(today) : h,
      ];
    });
  }

  void _add(Habit habit) {
    setState(() {
      habits = [...habits, habit];
    });
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Added ${habit.name}')));
  }

  void _openAddSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => AddHabitSheet(
        existingNames: [for (final h in habits) h.name],
        onSave: _add,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
              return HabitList(
                habits: habits,
                today: today,
                onToggle: _toggle,
              );
            }
            return HabitGrid(
              habits: habits,
              today: today,
              columns: width < 900 ? 2 : 3,
              onToggle: _toggle,
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddSheet,
        tooltip: 'Add habit',
        child: const Icon(Icons.add),
      ),
    );
  }
}
