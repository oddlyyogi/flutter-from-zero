import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../models/habit.dart';
import '../habits_view_model.dart';
import '../widgets/habit_avatar.dart';
import '../widgets/not_found_screen.dart';

class HabitDetailScreen extends StatelessWidget {
  const HabitDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<HabitsViewModel>();
    if (viewModel.isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator.adaptive()),
      );
    }
    final habit = viewModel.habitById(id);
    if (habit == null) {
      return NotFoundScreen(location: '/habit/$id');
    }
    return _HabitDetails(
      habit: habit,
      today: viewModel.today,
      onToggle: () => viewModel.toggleToday(habit),
    );
  }
}

class _HabitDetails extends StatelessWidget {
  const _HabitDetails({
    required this.habit,
    required this.today,
    required this.onToggle,
  });

  final Habit habit;
  final DateTime today;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final done = habit.isDoneOn(today);
    final textTheme = Theme.of(context).textTheme;
    final week = [
      for (var i = 6; i >= 0; i--)
        DateTime(today.year, today.month, today.day - i),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(habit.name)),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            Center(
              child: HabitAvatar(habit: habit, done: done, size: 120),
            ),
            const SizedBox(height: 16),
            Text(
              '${habit.streak(today)} day streak',
              textAlign: .center,
              style: textTheme.headlineMedium,
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: .spaceEvenly,
              children: [
                for (final day in week)
                  _DayDot(day: day, done: habit.isDoneOn(day)),
              ],
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: onToggle,
              icon: Icon(done ? Icons.undo : Icons.check),
              label: Text(done ? 'Undo today' : 'Mark today done'),
            ),
          ],
        ),
      ),
    );
  }
}

class _DayDot extends StatelessWidget {
  const _DayDot({required this.day, required this.done});

  final DateTime day;
  final bool done;

  static const _letters = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Column(
      children: [
        Text(_letters[day.weekday - 1]),
        const SizedBox(height: 4),
        Icon(
          done ? Icons.check_circle : Icons.circle_outlined,
          color: done ? colors.primary : colors.outline,
        ),
      ],
    );
  }
}
