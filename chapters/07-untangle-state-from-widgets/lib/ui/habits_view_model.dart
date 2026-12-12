import 'package:flutter/foundation.dart';

import '../data/habit_repository.dart';
import '../models/habit.dart';

class HabitsViewModel extends ChangeNotifier {
  HabitsViewModel({
    required this._repository,
    this._clock = DateTime.now,
  });

  final HabitRepository _repository;
  final DateTime Function() _clock;

  List<Habit> _habits = [];
  bool _isLoading = false;

  List<Habit> get habits => _habits;
  bool get isLoading => _isLoading;
  DateTime get today => _clock();

  Future<void> load() async {
    _isLoading = true;
    notifyListeners();
    _habits = await _repository.loadHabits();
    _isLoading = false;
    notifyListeners();
  }

  Habit? habitById(String id) {
    for (final habit in _habits) {
      if (habit.id == id) {
        return habit;
      }
    }
    return null;
  }

  Future<void> toggleToday(Habit habit) async {
    final updated = habit.toggled(today);
    _habits = [
      for (final h in _habits) h.id == habit.id ? updated : h,
    ];
    notifyListeners();
    await _repository.saveHabit(updated);
  }

  String? validateName(String? value) {
    final name = value?.trim() ?? '';
    if (name.isEmpty) {
      return 'Please enter a name';
    }
    if (name.length > 40) {
      return 'Keep it under 40 characters';
    }
    final taken = _habits.any(
      (h) => h.name.toLowerCase() == name.toLowerCase(),
    );
    if (taken) {
      return 'You already have this habit';
    }
    return null;
  }

  Future<Habit> addHabit(String name, String emoji) async {
    final habit = Habit(
      id: today.microsecondsSinceEpoch.toString(),
      name: name.trim(),
      emoji: emoji,
    );
    _habits = [..._habits, habit];
    notifyListeners();
    await _repository.saveHabit(habit);
    return habit;
  }
}
