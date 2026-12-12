import 'package:shared_preferences/shared_preferences.dart';

import '../models/sort_order.dart';
import 'settings_repository.dart';

class PrefsSettingsRepository implements SettingsRepository {
  final _prefs = SharedPreferencesAsync();

  static const _sortKey = 'sort_order';

  @override
  Future<SortOrder> loadSortOrder() async {
    final name = await _prefs.getString(_sortKey);
    return SortOrder.values.asNameMap()[name] ?? SortOrder.added;
  }

  @override
  Future<void> saveSortOrder(SortOrder order) async {
    await _prefs.setString(_sortKey, order.name);
  }
}
