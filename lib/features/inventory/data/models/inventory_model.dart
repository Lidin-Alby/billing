import 'package:billing_app/features/inventory/domain/entities/inventory_entity.dart';

class InventoryModel extends InventoryEntity {
  InventoryModel({
    super.id,
    required super.modelNo,
    required super.itemName,
    required super.price,
    required super.qty,
  });

  factory InventoryModel.fromMap(Map json) {
    return InventoryModel(
      id: json['id'] as int?,
      modelNo: json['model_no'],
      itemName: json['item_name'],
      price: (json['price'] as num).toDouble(),
      qty: json['qty'] as int,
    );
  }
  Map<String, Object?> toMap() {
    return {
      'model_no': modelNo,
      'item_name': itemName,
      'price': price,
      'qty': qty,
    };
  }

  factory InventoryModel.fromEntity(InventoryEntity entity) {
    return InventoryModel(
      modelNo: entity.modelNo,
      itemName: entity.itemName,
      price: entity.price,
      qty: entity.qty,
    );
  }
}
