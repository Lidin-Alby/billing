import 'package:billing_app/core/utils/result.dart';
import 'package:billing_app/features/customer/domain/entities/customer_entity.dart';
import 'package:billing_app/features/customer/domain/repositories/customer_repository.dart';

class AddCustomer {
  final CustomerRepository repository;

  AddCustomer(this.repository);
  Future<Result<int>> call(CustomerEntity customer) {
    return repository.addCustomer(customer);
  }
}
