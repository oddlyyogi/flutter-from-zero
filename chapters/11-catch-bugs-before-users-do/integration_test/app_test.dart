import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:streaks/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('add a habit and check it off', (tester) async {
    final name = 'Test ${DateTime.now().millisecondsSinceEpoch}';

    app.main();
    await tester.pumpAndSettle();
    expect(find.text('Streaks'), findsOneWidget);

    await tester.tap(find.byTooltip('Add habit'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), name);
    await tester.tap(find.text('Add habit').last);
    await tester.pumpAndSettle();
    expect(find.text('Added $name'), findsOneWidget);

    await tester.scrollUntilVisible(find.text(name), 200);
    await tester.tap(find.text(name));
    await tester.pumpAndSettle();
    expect(find.text('0 day streak'), findsOneWidget);

    await tester.tap(find.text('Mark today done'));
    await tester.pumpAndSettle();
    expect(find.text('1 day streak'), findsOneWidget);
  });
}
