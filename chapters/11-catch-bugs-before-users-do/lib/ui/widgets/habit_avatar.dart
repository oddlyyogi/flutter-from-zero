import 'package:material_ui/material_ui.dart';

import '../../models/habit.dart';

class HabitAvatar extends StatelessWidget {
  const HabitAvatar({
    super.key,
    required this.habit,
    required this.done,
    this.size = 48,
  });

  final Habit habit;
  final bool done;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Hero(
      tag: 'habit-${habit.id}',
      child: Material(
        type: .transparency,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
          width: size,
          height: size,
          alignment: .center,
          decoration: BoxDecoration(
            color: done ? colors.primary : colors.primaryContainer,
            shape: .circle,
          ),
          child: Text(
            habit.emoji,
            style: TextStyle(fontSize: size / 2),
          ),
        ),
      ),
    );
  }
}
