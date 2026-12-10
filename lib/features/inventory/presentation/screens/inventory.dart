import 'package:billing_app/features/inventory/presentation/widgets/new_product.dart';
import 'package:billing_app/features/inventory/presentation/widgets/stock.dart';
import 'package:flutter/material.dart';

class Inventory extends StatelessWidget {
  const Inventory({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(48, 48, 48, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: const [
          NewProduct(),
          SizedBox(height: 24),
          Expanded(child: Stock()),
        ],
      ),
    );
  }
}
