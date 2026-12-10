import 'package:billing_app/features/inventory/domain/repositories/inventory_repository.dart';

class DeleteInventoryItem {
  final InventoryRepository _inventoryRepository;

  DeleteInventoryItem(this._inventoryRepository);
  Future<int?> call(int id) {
    return _inventoryRepository.deleteInventoryItem(id);
  }
}
