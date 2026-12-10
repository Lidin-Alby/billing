import 'package:billing_app/features/inventory/domain/entities/inventory_entity.dart';
import 'package:billing_app/features/inventory/domain/repositories/inventory_repository.dart';

class UpdateInventoryItem {
  final InventoryRepository _inventoryRepository;

  UpdateInventoryItem(this._inventoryRepository);
  Future<int?> call(InventoryEntity item) {
    return _inventoryRepository.updateInventoryItem(item);
  }
}
