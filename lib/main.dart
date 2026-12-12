import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'data/habit_repository.dart';
import 'data/ideas_service.dart';
import 'data/in_memory_habit_repository.dart';
import 'data/prefs_settings_repository.dart';
import 'data/sample_habits.dart';
import 'data/settings_repository.dart';
import 'data/sqlite_habit_repository.dart';
import 'router.dart';
import 'ui/habits_view_model.dart';
import 'ui/theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final HabitRepository habits = kIsWeb
      ? InMemoryHabitRepository(sampleHabits(DateTime.now()))
      : await SqliteHabitRepository.open();

  runApp(
    MultiProvider(
      providers: [
        Provider.value(value: habits),
        Provider(create: (_) => IdeasService()),
        Provider<SettingsRepository>(
          create: (_) => PrefsSettingsRepository(),
        ),
        ChangeNotifierProvider(
          create: (context) => HabitsViewModel(
            repository: context.read(),
            settings: context.read(),
          )..load(),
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
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      themeMode: ThemeMode.system,
      routerConfig: router,
    );
  }
}
