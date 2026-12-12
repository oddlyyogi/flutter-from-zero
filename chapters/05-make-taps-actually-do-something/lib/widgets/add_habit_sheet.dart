import 'package:material_ui/material_ui.dart';

import '../models/habit.dart';

const habitEmojis = ['✅', '📚', '🚶', '💧', '🧘', '🏃', '🎹', '😴'];

class AddHabitSheet extends StatefulWidget {
  const AddHabitSheet({
    super.key,
    required this.existingNames,
    required this.onSave,
  });

  final List<String> existingNames;
  final ValueChanged<Habit> onSave;

  @override
  State<AddHabitSheet> createState() => _AddHabitSheetState();
}

class _AddHabitSheetState extends State<AddHabitSheet> {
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
    final taken = widget.existingNames.any(
      (n) => n.toLowerCase() == name.toLowerCase(),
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
    widget.onSave(
      Habit(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        name: name,
        emoji: _emoji,
      ),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, 16 + keyboard),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: .min,
          crossAxisAlignment: .stretch,
          children: [
            Text(
              'New habit',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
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
