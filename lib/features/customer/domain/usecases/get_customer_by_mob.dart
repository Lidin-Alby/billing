import 'package:billing_app/core/utils/result.dart';
import 'package:billing_app/features/customer/domain/entities/customer_entity.dart';
import 'package:billing_app/features/customer/domain/repositories/customer_repository.dart';

class GetCustomerByMob {
  final CustomerRepository _customerRepository;
  GetCustomerByMob(this._customerRepository);
  Future<Result<CustomerEntity>> call(String mob) {
    return _customerRepository.getCustomerByMob(mob);
  }
}
