import 'package:billing_app/features/customer/domain/entities/customer_entity.dart';

class CustomerModel extends CustomerEntity {
  CustomerModel({
    super.id,
    required super.mob,
    required super.name,
    required super.businessName,
    required super.gstNo,
    required super.address,
    required super.createdAt,
  });

  factory CustomerModel.fromJson(Map json) {
    return CustomerModel(
      mob: json['mob'],
      name: json['name'],
      businessName: json['business_name'],
      gstNo: json['gst_no'],
      address: json['address'],
      createdAt: json['created_at'],
    );
  }

  Map<String, Object?> toMap() {
    return {
      'mobile': mob,
      'name': name,
      'business_name': businessName,
      'gst_no': gstNo,
      'address': address,
    };
  }

  factory CustomerModel.fromEntity(CustomerEntity entity) {
    return CustomerModel(
      id: entity.id,
      mob: entity.mob,
      name: entity.name,
      businessName: entity.businessName,
      gstNo: entity.gstNo,
      address: entity.address,
      createdAt: entity.createdAt,
    );
  }
}
