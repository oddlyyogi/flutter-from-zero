import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:streaks/models/habit.dart';

import '../fakes.dart';

void main() {
  const walk = Habit(id: 'walk', name: 'Walk', emoji: '🚶');

  testWidgets('tapping the circle marks today done', (tester) async {
    await tester.pumpWidget(appWith([walk]));
    await tester.pump();
    expect(find.text('0 day streak'), findsOneWidget);

    await tester.tap(find.byTooltip('Mark today done'));
    await tester.pumpAndSettle();

    expect(find.text('1 day streak'), findsOneWidget);
    expect(find.byTooltip('Undo today'), findsOneWidget);
  });

  testWidgets('add form validates, then adds', (tester) async {
    await tester.pumpWidget(appWith([walk]));
    await tester.pump();

    await tester.tap(find.byTooltip('Add habit'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add habit').last);
    await tester.pump();
    expect(find.text('Please enter a name'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), 'walk');
    await tester.tap(find.text('Add habit').last);
    await tester.pump();
    expect(find.text('You already have this habit'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), 'Stretch');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();

    expect(find.text('Added Stretch'), findsOneWidget);
    expect(find.text('Stretch'), findsOneWidget);
  });
}
