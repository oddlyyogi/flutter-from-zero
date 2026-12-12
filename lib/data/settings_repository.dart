import '../models/sort_order.dart';

abstract class SettingsRepository {
  Future<SortOrder> loadSortOrder();

  Future<void> saveSortOrder(SortOrder order);
}
