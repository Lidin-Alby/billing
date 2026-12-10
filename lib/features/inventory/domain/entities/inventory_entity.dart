class InventoryEntity {
  final int? id;
  final String modelNo;
  final String itemName;
  final double price;
  final int qty;

  InventoryEntity({
    this.id,
    required this.modelNo,
    required this.itemName,
    required this.price,
    required this.qty,
  });

  InventoryEntity copyWith({
    int? id,
    String? modelNo,
    String? itemName,
    double? price,
    int? qty,
  }) {
    return InventoryEntity(
      id: id ?? this.id,
      modelNo: modelNo ?? this.modelNo,
      itemName: itemName ?? this.itemName,
      price: price ?? this.price,
      qty: qty ?? this.qty,
    );
  }
}
