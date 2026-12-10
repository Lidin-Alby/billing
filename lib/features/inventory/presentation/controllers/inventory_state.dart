import 'package:billing_app/features/inventory/domain/entities/inventory_entity.dart';

sealed class InventoryState {}

class InventoryInitial extends InventoryState {}

class InventoryLoaded extends InventoryState {
  final List<InventoryEntity> items;

  InventoryLoaded(this.items);
}

class InventoryLoading extends InventoryState {}

class InventoryError extends InventoryState {
  String? error;

  InventoryError(this.error);
}

sealed class InventoryAddState {}

class InventoryAddInitial extends InventoryAddState {}

class InventoryAddSuccess extends InventoryAddState {}

class InventoryAddLoading extends InventoryAddState {}

class InventoryAddError extends InventoryAddState {
  String? error;

  InventoryAddError(this.error);
}

sealed class InventoryUpdateState {}

class InventoryUpdateInitial extends InventoryUpdateState {}

class InventoryUpdateSuccess extends InventoryUpdateState {
  final InventoryEntity item;

  InventoryUpdateSuccess(this.item);
}

class InventoryUpdateLoading extends InventoryUpdateState {}

class InventoryUpdateError extends InventoryUpdateState {
  String? error;

  InventoryUpdateError(this.error);
}

sealed class InventoryDeleteState {}

class InventoryDeleteInitial extends InventoryDeleteState {}

class InventoryDeleteSuccess extends InventoryDeleteState {}

class InventoryDeleteLoading extends InventoryDeleteState {}

class InventoryDeleteError extends InventoryDeleteState {
  String? error;

  InventoryDeleteError(this.error);
}
