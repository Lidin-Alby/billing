import 'package:billing_app/features/inventory/domain/entities/inventory_entity.dart';
import 'package:billing_app/features/inventory/presentation/controllers/inventory_controller.dart';
import 'package:billing_app/features/inventory/presentation/controllers/inventory_state.dart';
import 'package:billing_app/shared/widgets/my_button.dart';
import 'package:billing_app/shared/widgets/my_container.dart';
import 'package:billing_app/shared/widgets/my_text_field.dart';
import 'package:flutter/material.dart';

class NewProduct extends StatefulWidget {
  const NewProduct({super.key});

  @override
  State<NewProduct> createState() => _NewProductState();
}

class _NewProductState extends State<NewProduct> {
  TextEditingController modelNoController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController qtyController = TextEditingController();
  TextEditingController priceController = TextEditingController();

  @override
  void initState() {
    inventoryController.inventoryAddState.addListener(() {
      if (inventoryController.inventoryAddState.value is InventoryAddSuccess) {
        clearfields();
        inventoryController.inventoryAddState.value = InventoryAddInitial();
      }
    });
    super.initState();
  }

  void clearfields() {
    modelNoController.clear();
    nameController.clear();
    qtyController.clear();
    priceController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return MyContainer(
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text('New Product', style: TextStyle(fontWeight: .w600)),
          SizedBox(height: 24),
          Row(
            crossAxisAlignment: .start,
            spacing: 24,
            children: [
              Expanded(
                flex: 2,
                child: Column(
                  children: [
                    MyTextField(
                      controller: modelNoController,
                      label: 'Model No.',
                    ),
                    SizedBox(height: 24),

                    MyTextField(controller: priceController, label: "price"),
                  ],
                ),
              ),
              Expanded(
                flex: 3,
                child: MyTextField(controller: nameController, label: 'Name'),
              ),
              Expanded(
                flex: 1,
                child: MyTextField(controller: qtyController, label: 'Qty'),
              ),
            ],
          ),
          ValueListenableBuilder(
            valueListenable: inventoryController.inventoryAddState,
            builder: (context, value, child) {
              return Column(
                children: [
                  Align(
                    alignment: .bottomEnd,
                    child: SizedBox(
                      width: 200,
                      child: value is InventoryAddLoading
                          ? Center(child: CircularProgressIndicator())
                          : MyButton(
                              onPressed: () {
                                inventoryController.addInventory(
                                  InventoryEntity(
                                    modelNo: modelNoController.text.trim(),
                                    itemName: nameController.text.trim(),
                                    price: double.parse(
                                      priceController.text.trim(),
                                    ),
                                    qty: int.parse(qtyController.text.trim()),
                                  ),
                                );
                              },
                              child: Text('Add Product'),
                            ),
                    ),
                  ),
                  if (value is InventoryAddError) Text(value.error!),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
