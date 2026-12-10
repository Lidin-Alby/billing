import 'package:billing_app/features/inventory/domain/entities/inventory_entity.dart';
import 'package:billing_app/features/inventory/domain/repositories/inventory_repository.dart';

class GetInventoryItems {
  final InventoryRepository _inventoryRepository;

  GetInventoryItems(this._inventoryRepository);
  Future<List<InventoryEntity>> call() {
    return _inventoryRepository.getInventoryItems();
  }
}
