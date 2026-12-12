import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../models/idea.dart';
import '../habits_view_model.dart';
import 'ideas_state.dart';
import 'ideas_view_model.dart';

class IdeasScreen extends StatelessWidget {
  const IdeasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<IdeasViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Habit ideas')),
      body: switch (viewModel.state) {
        IdeasLoading() => const Center(
          child: CircularProgressIndicator.adaptive(),
        ),
        IdeasFailed(:final message) => _Message(
          emoji: '⚠️',
          text: message,
          onRetry: viewModel.load,
        ),
        IdeasLoaded(ideas: []) => _Message(
          emoji: '🫙',
          text: 'No ideas right now',
          onRetry: viewModel.load,
        ),
        IdeasLoaded(:final ideas) => RefreshIndicator.adaptive(
          onRefresh: viewModel.load,
          child: ListView(
            children: [
              for (final idea in ideas) _IdeaTile(idea: idea),
            ],
          ),
        ),
      },
    );
  }
}

class _IdeaTile extends StatelessWidget {
  const _IdeaTile({required this.idea});

  final Idea idea;

  Future<void> _add(BuildContext context) async {
    final habits = context.read<HabitsViewModel>();
    await habits.addHabit(idea.name, idea.emoji);
    if (!context.mounted) {
      return;
    }
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Added ${idea.name}')));
  }

  @override
  Widget build(BuildContext context) {
    final habits = context.watch<HabitsViewModel>();
    final canAdd = habits.validateName(idea.name) == null;

    return ListTile(
      leading: Text(idea.emoji, style: const TextStyle(fontSize: 28)),
      title: Text(idea.name),
      trailing: IconButton(
        tooltip: canAdd ? 'Add habit' : 'Already added',
        onPressed: canAdd ? () => _add(context) : null,
        icon: Icon(canAdd ? Icons.add_circle : Icons.check),
      ),
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({
    required this.emoji,
    required this.text,
    required this.onRetry,
  });

  final String emoji;
  final String text;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: .min,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 48)),
          const SizedBox(height: 8),
          Text(text),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: const Text('Try again'),
          ),
        ],
      ),
    );
  }
}
