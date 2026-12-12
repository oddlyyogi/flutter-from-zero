import 'package:go_router/go_router.dart';

import 'ui/add_habit/add_habit_screen.dart';
import 'ui/habit_detail/habit_detail_screen.dart';
import 'ui/home/home_screen.dart';
import 'ui/widgets/not_found_screen.dart';

final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
      routes: [
        GoRoute(
          path: 'habit/:id',
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return HabitDetailScreen(id: id);
          },
        ),
      ],
    ),
    GoRoute(
      path: '/add',
      builder: (context, state) => const AddHabitScreen(),
    ),
  ],
  redirect: (context, state) {
    final uri = state.uri;
    if (uri.scheme == 'streaks') {
      return '/${uri.host}${uri.path}';
    }
    return null;
  },
  errorBuilder: (context, state) =>
      NotFoundScreen(location: state.uri.toString()),
);
