import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'data/habit_repository.dart';
import 'data/in_memory_habit_repository.dart';
import 'data/sample_habits.dart';
import 'router.dart';
import 'ui/habits_view_model.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        Provider<HabitRepository>(
          create: (_) =>
              InMemoryHabitRepository(sampleHabits(DateTime.now())),
        ),
        ChangeNotifierProvider(
          create: (context) =>
              HabitsViewModel(repository: context.read())..load(),
        ),
      ],
      child: const StreaksApp(),
    ),
  );
}

class StreaksApp extends StatelessWidget {
  const StreaksApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Streaks',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.teal),
      ),
      routerConfig: router,
    );
  }
}
