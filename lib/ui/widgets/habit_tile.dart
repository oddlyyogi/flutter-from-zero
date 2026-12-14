import 'package:material_ui/material_ui.dart';

import '../../models/habit.dart';
import '../../models/habit_stats.dart';
import 'habit_avatar.dart';

class HabitTile extends StatelessWidget {
  const HabitTile({
    super.key,
    required this.habit,
    required this.today,
    required this.stats,
    required this.onToggle,
    required this.onTap,
  });

  final Habit habit;
  final DateTime today;
  final HabitStats stats;
  final VoidCallback onToggle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final streak = stats.streak;
    final done = habit.isDoneOn(today);

    return Card(
      clipBehavior: .antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              HabitAvatar(habit: habit, done: done),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      habit.name,
                      maxLines: 1,
                      overflow: .ellipsis,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Row(
                      children: [
                        AnimatedOpacity(
                          opacity: streak > 0 ? 1 : 0.3,
                          duration: const Duration(milliseconds: 300),
                          child: const Icon(
                            Icons.local_fire_department,
                            size: 16,
                            color: Colors.orange,
                          ),
                        ),
                        const SizedBox(width: 4),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          child: Text(
                            '$streak day streak',
                            key: ValueKey(streak),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            'best ${stats.best}',
                            maxLines: 1,
                            overflow: .ellipsis,
                            style: TextStyle(color: colors.outline),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                tooltip: done ? 'Undo today' : 'Mark today done',
                onPressed: onToggle,
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  transitionBuilder: (child, animation) =>
                      ScaleTransition(scale: animation, child: child),
                  child: Icon(
                    done
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                    key: ValueKey(done),
                    color: done ? colors.primary : null,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
