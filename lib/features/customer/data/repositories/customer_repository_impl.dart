import 'package:billing_app/core/utils/result.dart';
import 'package:billing_app/database_helper.dart';
import 'package:billing_app/features/customer/data/models/customer_model.dart';
import 'package:billing_app/features/customer/domain/entities/customer_entity.dart';
import 'package:billing_app/features/customer/domain/repositories/customer_repository.dart';

class CustomerRepositoryImpl implements CustomerRepository {
  final DatabaseHelper _databaseHelper = dbHelper;
  final customers = 'customers';

  @override
  Future<Result<int>> addCustomer(CustomerEntity customer) async {
    final db = await _databaseHelper.database;
    try {
      final model = CustomerModel.fromEntity(customer);

      final id = await db.insert(customers, model.toMap());
      return Success(id);
    } catch (e) {
      return Error(e.toString());
    }
  }

  @override
  Future<Result<CustomerEntity>> getCustomerByMob(String mob) async {
    final db = await _databaseHelper.database;
    try {
      final result = await db.query(
        customers,
        where: 'mobile=?',
        whereArgs: [mob],
      );
      return Success(CustomerModel.fromJson(result.first));
    } catch (e) {
      return Error(e.toString());
    }
  }
}
