class CustomerEntity {
  final int? id;
  final String mob;
  final String name;
  final String businessName;
  final String gstNo;
  final String address;
  final DateTime? createdAt;

  CustomerEntity({
    this.id,
    required this.mob,
    required this.name,
    required this.businessName,
    required this.gstNo,
    required this.address,
    this.createdAt,
  });

  CustomerEntity copyWith({
    int? id,
    String? mob,
    String? name,
    String? businessName,
    String? gstNo,
    String? address,
    DateTime? createdAt,
  }) {
    return CustomerEntity(
      id: id ?? this.id,
      mob: mob ?? this.mob,
      name: name ?? this.name,
      businessName: businessName ?? this.businessName,
      gstNo: gstNo ?? this.gstNo,
      address: address ?? this.address,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
