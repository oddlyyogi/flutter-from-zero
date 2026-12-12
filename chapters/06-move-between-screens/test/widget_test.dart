import 'package:flutter_test/flutter_test.dart';

import 'package:streaks/main.dart';

void main() {
  testWidgets('Home shows the sample habits', (tester) async {
    await tester.pumpWidget(const StreaksApp());

    expect(find.text('Streaks'), findsOneWidget);
    expect(find.text('Read 10 pages'), findsOneWidget);
    expect(find.text('3 day streak'), findsOneWidget);
  });
}
