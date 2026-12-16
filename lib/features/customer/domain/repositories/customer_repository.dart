import 'package:billing_app/core/utils/result.dart';
import 'package:billing_app/features/customer/domain/entities/customer_entity.dart';

abstract class CustomerRepository {
  Future<Result<int>> addCustomer(CustomerEntity customer);
  Future<Result<CustomerEntity>> getCustomerByMob(String mob);
}
