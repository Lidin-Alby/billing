import 'package:billing_app/features/inventory/presentation/widgets/new_product.dart';
import 'package:billing_app/features/inventory/presentation/widgets/stock.dart';
import 'package:flutter/material.dart';

class Inventory extends StatelessWidget {
  const Inventory({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(48),
          child: Column(
            children: [NewProduct(), SizedBox(height: 24), Stock()],
          ),
        ),
      ],
    );
  }
}
