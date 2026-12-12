import 'package:material_ui/material_ui.dart';

import 'router.dart';

void main() {
  runApp(const StreaksApp());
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
