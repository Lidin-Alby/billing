import 'package:billing_app/core/utils/result.dart';
import 'package:billing_app/features/customer/data/repositories/customer_repository_impl.dart';
import 'package:billing_app/features/customer/domain/entities/customer_entity.dart';
import 'package:billing_app/features/customer/domain/usecases/add_customer.dart';
import 'package:billing_app/features/customer/domain/usecases/get_customer_by_mob.dart';
import 'package:billing_app/features/customer/presentation/controllers/customer_state.dart';
import 'package:flutter/widgets.dart';

class CustomerController extends ChangeNotifier {
  late final GetCustomerByMob _getCustomerByMob;
  late final AddCustomer _addCustomer;
  CustomerState getCustomerState = CustomersInitialState();
  CustomerAddState customerAddState = CustomerAddInitial();
  CustomerController() {
    final customerRepository = CustomerRepositoryImpl();
    _getCustomerByMob = GetCustomerByMob(customerRepository);
    _addCustomer = AddCustomer(customerRepository);
  }

  void getCustomerByMob(String mob) async {
    getCustomerState = CustomersLoadingState();
    notifyListeners();
    final result = await _getCustomerByMob(mob);
    switch (result) {
      case Success<CustomerEntity>(:var data):
        getCustomerState = CustomersLoaded([data]);
      case Error<CustomerEntity>(:var message):
        getCustomerState = CustomersLoadError(message);
    }
    notifyListeners();
  }

  void addCustomer(CustomerEntity customer) async {
    customerAddState = CustomerAddLoading();
    notifyListeners();
    await Future.delayed(Duration(seconds: 3));

    final result = await _addCustomer(customer);
    switch (result) {
      case Success<int>(:var data):
        final updated = customer.copyWith(id: data);
        customerAddState = CustomerAddSuccess(updated);

      case Error<int>(:var message):
        customerAddState = CustomerAddError(message);
    }
    notifyListeners();
  }
}

final CustomerController customerController = CustomerController();
