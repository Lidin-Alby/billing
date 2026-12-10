import 'package:billing_app/database_helper.dart';
import 'package:billing_app/features/inventory/data/models/inventory_model.dart';
import 'package:billing_app/features/inventory/domain/entities/inventory_entity.dart';
import 'package:billing_app/features/inventory/domain/repositories/inventory_repository.dart';

class InventoryRepositoryImpl implements InventoryRepository {
  final DatabaseHelper _databaseHelper = dbHelper;
  final inventory = 'inventory';

  InventoryRepositoryImpl();
  @override
  Future<List<InventoryEntity>> getInventoryItems() async {
    final db = await _databaseHelper.database;
    List items = await db.query(inventory);
    return items.map((e) => InventoryModel.fromMap(e)).toList();
  }

  @override
  Future<InventoryEntity?> getInventoryWithId(int id) async {
    final db = await _databaseHelper.database;
    final rows = await db.query(inventory, where: 'id=?', whereArgs: [id]);
    if (rows.isEmpty) {
      return null;
    }
    return InventoryModel.fromMap(rows.first);
  }

  @override
  Future<int> addInventoryItem(InventoryEntity item) async {
    final db = await _databaseHelper.database;
    final model = InventoryModel.fromEntity(item);
    try {
      final id = await db.insert(inventory, model.toMap());
      return id;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<int> deleteInventoryItem(int id) async {
    final db = await _databaseHelper.database;
    final rows = await db.delete(inventory, where: 'id=?', whereArgs: [id]);
    return rows;
  }

  @override
  Future<int> updateInventoryItem(InventoryEntity item) async {
    final db = await _databaseHelper.database;
    final model = InventoryModel.fromEntity(item);

    final rows = await db.update(
      inventory,
      model.toMap(),
      where: 'id=?',
      whereArgs: [item.id],
    );
    return rows;
  }
}
