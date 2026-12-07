import 'package:billing_app/widgets/my_button.dart';
import 'package:billing_app/widgets/my_container.dart';
import 'package:billing_app/widgets/my_text_field.dart';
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
          Align(
            alignment: .bottomEnd,
            child: SizedBox(
              width: 200,
              child: MyButton(onPressed: () {}, child: Text('Add Product')),
            ),
          ),
        ],
      ),
    );
  }
}
