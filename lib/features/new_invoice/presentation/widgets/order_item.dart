import 'package:billing_app/shared/widgets/my_button.dart';
import 'package:flutter/material.dart';

class OrderItem extends StatefulWidget {
  const OrderItem({super.key});

  @override
  State<OrderItem> createState() => _OrderItemState();
}

class _OrderItemState extends State<OrderItem> {
  TextEditingController qtyController = TextEditingController(text: '1');
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: .symmetric(vertical: 12),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              'Clay Pot',
              style: TextStyle(fontSize: 16, fontWeight: .w500),
            ),
          ),
          Expanded(
            child: Text(
              '₹700',
              style: TextStyle(fontSize: 16, fontWeight: .w500),
            ),
          ),
          Expanded(
            flex: 2,
            child: Row(
              spacing: 12,
              children: [
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.black,
                    side: BorderSide(
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),

                    shape: RoundedRectangleBorder(borderRadius: .circular(8)),
                  ),
                  child: Icon(Icons.remove),
                ),
                SizedBox(
                  width: 50,
                  child: TextField(
                    controller: qtyController,
                    textAlign: .center,
                    cursorColor: Theme.of(context).colorScheme.onPrimary,
                    decoration: InputDecoration(
                      isDense: true,
                      border: OutlineInputBorder(borderRadius: .circular(24)),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: .circular(24),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: .circular(24),
                      ),
                    ),
                  ),
                ),
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.black,
                    side: BorderSide(
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),

                    shape: RoundedRectangleBorder(borderRadius: .circular(8)),
                  ),
                  child: Icon(Icons.add),
                ),
              ],
            ),
          ),
          Expanded(
            child: Text(
              '₹700',
              style: TextStyle(fontSize: 16, fontWeight: .w500),
            ),
          ),
          MyButton(onPressed: () {}, child: Text('Delete')),
        ],
      ),
    );
  }
}
