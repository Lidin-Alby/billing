import 'package:billing_app/features/inventory/presentation/controllers/inventory_controller.dart';
import 'package:billing_app/features/inventory/presentation/controllers/inventory_state.dart';
import 'package:billing_app/shared/widgets/my_container.dart';
import 'package:flutter/material.dart';

class Stock extends StatefulWidget {
  const Stock({super.key});

  @override
  State<Stock> createState() => _StockState();
}

class _StockState extends State<Stock> {
  @override
  void initState() {
    super.initState();
    inventoryController.getInventory();
  }

  @override
  void dispose() {
    // inventoryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MyContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Stock', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 24),
          Expanded(
            child: ValueListenableBuilder<InventoryState>(
              valueListenable: inventoryController.inventoryState,
              builder: (context, value, child) {
                switch (value) {
                  case InventoryInitial():
                    return const Center(child: Text('Something went wrong'));
                  case InventoryLoading():
                    return const Center(child: CircularProgressIndicator());
                  case InventoryError(:var error):
                    return Center(child: Text(error.toString()));
                  case InventoryLoaded(:var items):
                    if (items.isEmpty) {
                      return const Center(child: Text('Nothing in inventory'));
                    }

                    return Column(
                      children: [
                        const Row(
                          children: [
                            Expanded(child: Text('Model No.')),
                            Expanded(child: Text('Product Name')),
                            Expanded(child: Text('Price')),
                            Expanded(child: Text('Qty')),
                            SizedBox(width: 48),
                            SizedBox(width: 48),
                          ],
                        ),
                        const Divider(),
                        Expanded(
                          child: ListView.builder(
                            itemCount: items.length,
                            itemBuilder: (context, index) {
                              final item = items[index];
                              return Column(
                                children: [
                                  Row(
                                    children: [
                                      Expanded(child: Text(item.modelNo)),
                                      Expanded(child: Text(item.itemName)),
                                      Expanded(
                                        child: Text(item.price.toString()),
                                      ),
                                      Expanded(
                                        child: Text(item.qty.toString()),
                                      ),
                                      SizedBox(
                                        width: 48,
                                        child: IconButton(
                                          splashColor: Colors.red,
                                          onPressed: () {},
                                          icon: const Icon(Icons.edit_outlined),
                                        ),
                                      ),
                                      SizedBox(
                                        width: 48,
                                        child: IconButton(
                                          splashColor: Colors.grey,
                                          color: Colors.red,
                                          onPressed: () {},
                                          icon: const Icon(
                                            Icons.delete_outline,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Divider(),
                                ],
                              );
                            },
                          ),
                        ),
                      ],
                    );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
