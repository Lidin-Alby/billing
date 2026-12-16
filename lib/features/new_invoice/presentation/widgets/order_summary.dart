import 'package:billing_app/shared/widgets/my_button.dart';
import 'package:flutter/material.dart';

class OrderSummary extends StatelessWidget {
  const OrderSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      padding: .all(24),

      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        border: Border(
          left: BorderSide(color: Theme.of(context).colorScheme.secondary),
        ),
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            'Order Summary',
            style: TextStyle(fontSize: 20, fontWeight: .bold),
          ),
          SizedBox(height: 24),
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Text('Clay Pot', style: TextStyle(fontWeight: .w500)),
              Text('₹700.0', style: TextStyle(fontWeight: .w500)),
            ],
          ),
          SizedBox(height: 100),
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Text('Total', style: TextStyle(fontWeight: .bold, fontSize: 28)),
              Text(
                '₹70,000.0',
                style: TextStyle(fontWeight: .bold, fontSize: 28),
              ),
            ],
          ),
          SizedBox(height: 28),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.black,
              shape: RoundedRectangleBorder(borderRadius: .circular(12)),
              side: BorderSide(color: Theme.of(context).colorScheme.onPrimary),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12.0),
              child: Center(
                child: Row(
                  mainAxisSize: .min,
                  children: [
                    Text(
                      'Cancel Order',
                      style: TextStyle(fontSize: 18, fontWeight: .bold),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: 8),
          MyButton(
            onPressed: () {},
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Center(
                child: Row(
                  spacing: 8,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Generate Bill',
                      style: TextStyle(fontSize: 18, fontWeight: .bold),
                    ),
                    Icon(Icons.arrow_forward, size: 28),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
