import 'package:billing_app/features/inventory/domain/entities/inventory_entity.dart';

abstract class InventoryRepository {
  Future<List<InventoryEntity>> getInventoryItems();
  Future<InventoryEntity?> getInventoryWithId(int id);
  Future<int> addInventoryItem(InventoryEntity item);
  Future<int> deleteInventoryItem(int id);
  Future<int> updateInventoryItem(InventoryEntity item);
}
