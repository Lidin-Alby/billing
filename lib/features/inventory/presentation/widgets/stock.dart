import 'package:billing_app/widgets/my_container.dart';
import 'package:flutter/material.dart';

class Stock extends StatelessWidget {
  const Stock({super.key});

  @override
  Widget build(BuildContext context) {
    return MyContainer(
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text('Stock', style: TextStyle(fontWeight: .w600)),
          SizedBox(height: 24),
          Row(
            children: [
              Expanded(child: Text('Model No.')),
              Expanded(child: Text('Product Name')),
              Expanded(child: Text('Price')),
              Expanded(child: Text("Qty")),
              Expanded(child: Text('')),
              Expanded(child: Text('')),
            ],
          ),
          Divider(),
          Row(
            children: [
              Expanded(child: Text('V0010')),
              Expanded(child: Text('Clay Pot')),
              Expanded(child: Text('₹700.0')),
              Expanded(child: Text("10")),
              Expanded(
                child: IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.edit_outlined),
                ),
              ),
              Expanded(
                child: IconButton(
                  splashColor: Colors.grey,
                  color: Colors.red,
                  onPressed: () {},
                  icon: Icon(Icons.delete_outline),
                ),
              ),
            ],
          ),
          Divider(),
        ],
      ),
    );
  }
}
