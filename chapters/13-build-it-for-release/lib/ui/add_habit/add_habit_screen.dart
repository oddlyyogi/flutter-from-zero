import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../habits_view_model.dart';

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
  bool _doneToday = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    final viewModel = context.read<HabitsViewModel>();
    final habit = await viewModel.addHabit(
      _nameController.text,
      _emoji,
      doneToday: _doneToday,
    );
    if (mounted) {
      context.pop(habit);
    }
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
              validator: context.read<HabitsViewModel>().validateName,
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
            const SizedBox(height: 8),
            SwitchListTile.adaptive(
              title: const Text('Already done today'),
              value: _doneToday,
              onChanged: (value) {
                setState(() => _doneToday = value);
              },
            ),
            const SizedBox(height: 8),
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
