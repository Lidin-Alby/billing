import 'package:billing_app/widgets/my_button.dart';
import 'package:billing_app/widgets/my_container.dart';
import 'package:billing_app/widgets/my_text_field.dart';
import 'package:flutter/material.dart';

class CustomerDetails extends StatefulWidget {
  const CustomerDetails({super.key});

  @override
  State<CustomerDetails> createState() => _CustomerDetailsState();
}

class _CustomerDetailsState extends State<CustomerDetails> {
  TextEditingController mob = TextEditingController();
  TextEditingController name = TextEditingController();
  TextEditingController gstNo = TextEditingController();
  TextEditingController businessName = TextEditingController();
  TextEditingController address = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return MyContainer(
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text('Customer Details', style: TextStyle(fontWeight: .w600)),
          SizedBox(height: 24),
          Row(
            crossAxisAlignment: .start,
            children: [
              Expanded(
                child: Column(
                  spacing: 24,
                  children: [
                    MyTextField(controller: mob, label: 'Mobile No.'),
                    MyTextField(controller: businessName, label: 'Name'),
                    MyTextField(controller: businessName, label: 'GST No.'),
                  ],
                ),
              ),
              SizedBox(width: 12),
              MyButton(child: Icon(Icons.search), onPressed: () {}),
              SizedBox(width: 24),
              Expanded(
                child: Column(
                  spacing: 24,
                  children: [
                    MyTextField(
                      controller: businessName,
                      label: 'Business Name',
                    ),
                    MyTextField(
                      controller: businessName,
                      label: 'Address',
                      maxLines: 5,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
