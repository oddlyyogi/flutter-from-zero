import 'package:flutter/foundation.dart';

import '../data/habit_repository.dart';
import '../data/settings_repository.dart';
import '../models/habit.dart';
import '../models/habit_stats.dart';
import '../models/sort_order.dart';

class HabitsViewModel extends ChangeNotifier {
  HabitsViewModel({
    required this._repository,
    required this._settings,
    this._clock = DateTime.now,
  });

  final HabitRepository _repository;
  final SettingsRepository _settings;
  final DateTime Function() _clock;

  List<Habit> _habits = [];
  List<Habit> _sorted = [];
  Map<String, HabitStats> _stats = {};
  bool _isLoading = false;
  SortOrder _sortOrder = SortOrder.added;

  bool get isLoading => _isLoading;
  SortOrder get sortOrder => _sortOrder;
  DateTime get today => _clock();

  List<Habit> get habits => _sorted;

  HabitStats statsOf(Habit habit) =>
      _stats[habit.id] ?? (streak: 0, best: 0);

  void _sort() {
    _sorted = switch (_sortOrder) {
      SortOrder.added => _habits,
      SortOrder.name => [..._habits]..sort(_byName),
      SortOrder.streak => [..._habits]..sort(_byStreak),
    };
  }

  int _byName(Habit a, Habit b) =>
      a.name.toLowerCase().compareTo(b.name.toLowerCase());

  int _byStreak(Habit a, Habit b) =>
      statsOf(b).streak.compareTo(statsOf(a).streak);

  void _update(Habit habit) {
    _stats[habit.id] = habitStats(habit, today);
    _sort();
    notifyListeners();
  }

  Future<void> load() async {
    _isLoading = true;
    notifyListeners();
    _sortOrder = await _settings.loadSortOrder();
    _habits = await _repository.loadHabits();
    final input = (_habits, today);
    _stats = _habits.length > 200
        ? await compute(statsFor, input)
        : statsFor(input);
    _sort();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> setSortOrder(SortOrder order) async {
    _sortOrder = order;
    _sort();
    notifyListeners();
    await _settings.saveSortOrder(order);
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
    _update(updated);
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

  Future<Habit> addHabit(
    String name,
    String emoji, {
    bool doneToday = false,
  }) async {
    final habit = Habit(
      id: today.microsecondsSinceEpoch.toString(),
      name: name.trim(),
      emoji: emoji,
      doneDays: {if (doneToday) dateOnly(today)},
    );
    _habits = [..._habits, habit];
    _update(habit);
    await _repository.saveHabit(habit);
    return habit;
  }
}
