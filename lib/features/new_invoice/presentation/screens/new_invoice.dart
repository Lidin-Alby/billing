import 'package:billing_app/features/new_invoice/presentation/widgets/customer_details.dart';
import 'package:billing_app/features/new_invoice/presentation/widgets/order_item.dart';
import 'package:billing_app/features/new_invoice/presentation/widgets/order_summary.dart';
import 'package:billing_app/shared/widgets/my_button.dart';
import 'package:billing_app/shared/widgets/my_container.dart';
import 'package:billing_app/shared/widgets/my_text_field.dart';

import 'package:flutter/material.dart';

class NewInvoice extends StatefulWidget {
  const NewInvoice({super.key});

  @override
  State<NewInvoice> createState() => _NewInvoiceState();
}

class _NewInvoiceState extends State<NewInvoice> {
  TextEditingController searchProductController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: .start,
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(48),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  CustomerDetails(),

                  SizedBox(height: 40),
                  MyContainer(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          'Order Details',
                          style: TextStyle(fontWeight: .w600),
                        ),
                        SizedBox(height: 24),
                        Row(
                          spacing: 12,
                          children: [
                            SizedBox(
                              width: 375,
                              child: MyTextField(
                                controller: searchProductController,
                                label: 'Search Product',
                              ),
                            ),
                            MyButton(
                              onPressed: () {},
                              child: Icon(Icons.search),
                            ),
                          ],
                        ),
                        SizedBox(height: 24),
                        OrderItem(),
                        Divider(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        OrderSummary(),
      ],
    );
  }
}
