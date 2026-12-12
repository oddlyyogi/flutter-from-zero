import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'ui/add_habit/add_habit_screen.dart';
import 'ui/habit_detail/habit_detail_screen.dart';
import 'ui/home/home_screen.dart';
import 'ui/ideas/ideas_screen.dart';
import 'ui/ideas/ideas_view_model.dart';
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
    GoRoute(
      path: '/ideas',
      builder: (context, state) => ChangeNotifierProvider(
        create: (context) =>
            IdeasViewModel(service: context.read())..load(),
        child: const IdeasScreen(),
      ),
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
