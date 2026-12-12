import 'package:streaks/data/settings_repository.dart';
import 'package:streaks/models/sort_order.dart';

class FakeSettingsRepository implements SettingsRepository {
  SortOrder saved = SortOrder.added;

  @override
  Future<SortOrder> loadSortOrder() async => saved;

  @override
  Future<void> saveSortOrder(SortOrder order) async {
    saved = order;
  }
}
