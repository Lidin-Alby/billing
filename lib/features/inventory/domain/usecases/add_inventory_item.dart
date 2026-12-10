import 'package:billing_app/features/inventory/domain/entities/inventory_entity.dart';
import 'package:billing_app/features/inventory/domain/repositories/inventory_repository.dart';

class AddInventoryItem {
  final InventoryRepository _inventoryRepository;

  AddInventoryItem(this._inventoryRepository);
  Future<int?> call(InventoryEntity item) {
    return _inventoryRepository.addInventoryItem(item);
  }
}
