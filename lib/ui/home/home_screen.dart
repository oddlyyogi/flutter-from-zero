import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../models/habit.dart';
import '../../models/sort_order.dart';
import '../habits_view_model.dart';
import '../widgets/habit_grid.dart';
import '../widgets/habit_list.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> _openAdd(BuildContext context) async {
    final habit = await context.push<Habit>('/add');
    if (habit == null || !context.mounted) {
      return;
    }
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Added ${habit.name}')));
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<HabitsViewModel>();

    void open(Habit habit) => context.go('/habit/${habit.id}');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Streaks'),
        actions: [
          IconButton(
            tooltip: 'Habit ideas',
            onPressed: () => context.push('/ideas'),
            icon: const Icon(Icons.lightbulb_outline),
          ),
          ListenableBuilder(
            listenable: viewModel,
            builder: (context, _) => PopupMenuButton<SortOrder>(
              icon: const Icon(Icons.sort),
              tooltip: 'Sort habits',
              initialValue: viewModel.sortOrder,
              onSelected: viewModel.setSortOrder,
              itemBuilder: (context) => [
                for (final order in SortOrder.values)
                  PopupMenuItem(
                    value: order,
                    child: Text(order.label),
                  ),
              ],
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: viewModel,
          builder: (context, _) {
            if (viewModel.isLoading) {
              return const Center(
                child: CircularProgressIndicator.adaptive(),
              );
            }
            return LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                if (width < 600) {
                  return HabitList(
                    habits: viewModel.habits,
                    today: viewModel.today,
                    statsOf: viewModel.statsOf,
                    onToggle: viewModel.toggleToday,
                    onOpen: open,
                  );
                }
                return HabitGrid(
                  habits: viewModel.habits,
                  today: viewModel.today,
                  statsOf: viewModel.statsOf,
                  columns: width < 900 ? 2 : 3,
                  onToggle: viewModel.toggleToday,
                  onOpen: open,
                );
              },
            );
          },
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
