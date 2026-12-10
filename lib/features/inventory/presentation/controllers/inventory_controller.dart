import 'package:billing_app/features/inventory/data/repositories/inventory_repository_impl.dart';
import 'package:billing_app/features/inventory/domain/entities/inventory_entity.dart';
import 'package:billing_app/features/inventory/domain/usecases/add_inventory_item.dart';
import 'package:billing_app/features/inventory/domain/usecases/delete_inventory_item.dart';
import 'package:billing_app/features/inventory/domain/usecases/get_inventory_items.dart';
import 'package:billing_app/features/inventory/domain/usecases/update_inventory_item.dart';
import 'package:billing_app/features/inventory/presentation/controllers/inventory_state.dart';
import 'package:flutter/widgets.dart';

final inventoryController = InventoryController();

class InventoryController {
  late GetInventoryItems _getAllItems;
  late AddInventoryItem _addInventoryItem;
  late UpdateInventoryItem _updateInventoryItem;
  late DeleteInventoryItem _deleteInventoryItem;

  ValueNotifier<InventoryState> inventoryState = ValueNotifier(
    InventoryInitial(),
  );
  ValueNotifier<InventoryAddState> inventoryAddState = ValueNotifier(
    InventoryAddInitial(),
  );
  ValueNotifier<InventoryUpdateState> inventoryUpdateState = ValueNotifier(
    InventoryUpdateInitial(),
  );
  ValueNotifier<InventoryDeleteState> inventoryDeleteState = ValueNotifier(
    InventoryDeleteInitial(),
  );

  InventoryController() {
    final repository = InventoryRepositoryImpl();
    _getAllItems = GetInventoryItems(repository);
    _addInventoryItem = AddInventoryItem(repository);
    _updateInventoryItem = UpdateInventoryItem(repository);
    _deleteInventoryItem = DeleteInventoryItem(repository);
  }
  void getInventory() async {
    inventoryState.value = InventoryLoading();

    final items = await _getAllItems();
    inventoryState.value = InventoryLoaded(items);
  }

  void addInventory(InventoryEntity item) async {
    inventoryAddState.value = InventoryAddLoading();

    final id = await _addInventoryItem(item);
    inventoryAddState.value = InventoryAddSuccess();
    try {
      final state = inventoryState.value;
      if (state is! InventoryLoaded) return;
      inventoryState.value = InventoryLoaded([
        ...state.items,
        item.copyWith(id: id),
      ]);
    } catch (e) {
      print(e);
    }
  }

  void updateInventory(InventoryEntity item) async {
    inventoryUpdateState.value = InventoryUpdateLoading();

    await _updateInventoryItem(item);
    inventoryUpdateState.value = InventoryUpdateSuccess(
      item.copyWith(id: item.id),
    );
  }

  void deleteInventory(int id) async {
    inventoryDeleteState.value = InventoryDeleteLoading();

    await _deleteInventoryItem(id);
    inventoryDeleteState.value = InventoryDeleteSuccess();
  }
}
