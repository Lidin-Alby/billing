import 'package:billing_app/features/customer/domain/entities/customer_entity.dart';

sealed class CustomerState {}

class CustomersInitialState extends CustomerState {}

class CustomersLoaded extends CustomerState {
  final List<CustomerEntity> customers;

  CustomersLoaded(this.customers);
}

class CustomersLoadingState extends CustomerState {}

class CustomersLoadError extends CustomerState {
  final String? error;

  CustomersLoadError(this.error);
}

sealed class CustomerAddState {}

class CustomerAddInitial extends CustomerAddState {}

class CustomerAddSuccess extends CustomerAddState {
  final CustomerEntity customer;

  CustomerAddSuccess(this.customer);
}

class CustomerAddLoading extends CustomerAddState {}

class CustomerAddError extends CustomerAddState {
  String? error;

  CustomerAddError(this.error);
}
