import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../data/habit_store.dart';
import '../models/habit.dart';

const habitEmojis = ['✅', '📚', '🚶', '💧', '🧘', '🏃', '🎹', '😴'];

class AddHabitScreen extends StatefulWidget {
  const AddHabitScreen({super.key});

  @override
  State<AddHabitScreen> createState() => _AddHabitScreenState();
}

class _AddHabitScreenState extends State<AddHabitScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  String _emoji = habitEmojis.first;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  String? _validateName(String? value) {
    final name = value?.trim() ?? '';
    if (name.isEmpty) {
      return 'Please enter a name';
    }
    if (name.length > 40) {
      return 'Keep it under 40 characters';
    }
    final taken = habitsNotifier.value.any(
      (h) => h.name.toLowerCase() == name.toLowerCase(),
    );
    if (taken) {
      return 'You already have this habit';
    }
    return null;
  }

  void _save() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    final name = _nameController.text.trim();
    final habit = Habit(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: name,
      emoji: _emoji,
    );
    context.pop(habit);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New habit')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameController,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Name',
                hintText: 'e.g. Read 10 pages',
                border: OutlineInputBorder(),
              ),
              textCapitalization: .sentences,
              textInputAction: .done,
              validator: _validateName,
              onFieldSubmitted: (_) => _save(),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              children: [
                for (final emoji in habitEmojis)
                  ChoiceChip(
                    label: Text(emoji),
                    selected: emoji == _emoji,
                    onSelected: (_) {
                      setState(() => _emoji = emoji);
                    },
                  ),
              ],
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _save,
              child: const Text('Add habit'),
            ),
          ],
        ),
      ),
    );
  }
}
