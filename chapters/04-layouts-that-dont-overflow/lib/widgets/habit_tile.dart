import 'package:material_ui/material_ui.dart';

import '../models/habit.dart';

class HabitTile extends StatelessWidget {
  const HabitTile({
    super.key,
    required this.habit,
    required this.today,
  });

  final Habit habit;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final streak = habit.streak(today);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              alignment: .center,
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                shape: .circle,
              ),
              child: Text(
                habit.emoji,
                style: const TextStyle(fontSize: 24),
              ),
            ),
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
                  Text('$streak day streak'),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              Icons.local_fire_department,
              color: streak > 0 ? Colors.orange : colors.outline,
            ),
          ],
        ),
      ),
    );
  }
}
