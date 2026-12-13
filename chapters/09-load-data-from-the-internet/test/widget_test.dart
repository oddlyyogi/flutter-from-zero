import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:streaks/data/in_memory_habit_repository.dart';
import 'package:streaks/data/sample_habits.dart';
import 'package:streaks/main.dart';
import 'package:streaks/ui/habits_view_model.dart';

import 'fake_settings_repository.dart';

void main() {
  testWidgets('Home shows the sample habits', (tester) async {
    final repository = InMemoryHabitRepository(
      sampleHabits(DateTime.now()),
    );
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => HabitsViewModel(
          repository: repository,
          settings: FakeSettingsRepository(),
        )..load(),
        child: const StreaksApp(),
      ),
    );
    await tester.pump();

    expect(find.text('Streaks'), findsOneWidget);
    expect(find.text('Read 10 pages'), findsOneWidget);
    expect(find.text('3 day streak'), findsOneWidget);
  });
}
