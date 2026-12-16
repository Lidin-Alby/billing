import 'package:billing_app/features/customer/domain/entities/customer_entity.dart';
import 'package:billing_app/features/customer/presentation/controllers/customer_controller.dart';
import 'package:billing_app/features/customer/presentation/controllers/customer_state.dart';
import 'package:billing_app/shared/my_snackbar.dart';
import 'package:billing_app/shared/widgets/my_button.dart';
import 'package:billing_app/shared/widgets/my_container.dart';
import 'package:billing_app/shared/widgets/my_text_field.dart';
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
  final ValueNotifier<bool> _isExpand = ValueNotifier<bool>(false);

  @override
  void initState() {
    customerController.addListener(_onAddCustomer);
    super.initState();
  }

  void _onAddCustomer() {
    final state = customerController.customerAddState;
    if (state is CustomerAddSuccess) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(mySnackbar(message: 'Customer Added Sucessfully'));
    }
    if (state is CustomerAddError) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(mySnackbar(message: state.error!, isError: true));
    }
  }

  void clearFields() {
    mob.clear();
    name.clear();
    businessName.clear();
    gstNo.clear();
    address.clear();
  }

  @override
  void dispose() {
    customerController.dispose();
    clearFields();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MyContainer(
      child: Column(
        crossAxisAlignment: .start,
        children: [
          InkWell(
            onTap: () {
              _isExpand.value = !_isExpand.value;
            },
            child: Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text('Customer Details', style: TextStyle(fontWeight: .w600)),
                Icon(Icons.keyboard_arrow_down_rounded),
              ],
            ),
          ),
          ValueListenableBuilder(
            valueListenable: _isExpand,
            builder: (context, value, child) {
              return AnimatedSize(
                duration: Duration(milliseconds: 200),
                child: value
                    ? Column(
                        children: [
                          SizedBox(height: 24),

                          Row(
                            crossAxisAlignment: .start,
                            children: [
                              Expanded(
                                child: Column(
                                  spacing: 24,
                                  children: [
                                    MyTextField(
                                      controller: mob,
                                      label: 'Mobile No.',
                                    ),
                                    MyTextField(
                                      controller: name,
                                      label: 'Name',
                                    ),
                                    MyTextField(
                                      controller: gstNo,
                                      label: 'GST No.',
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 12),
                              MyButton(
                                child: Icon(Icons.search),
                                onPressed: () {},
                              ),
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
                                      controller: address,
                                      label: 'Address',
                                      maxLines: 5,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          ListenableBuilder(
                            listenable: customerController,
                            builder: (context, child) {
                              if (customerController.customerAddState
                                  is CustomerAddLoading) {
                                return CircularProgressIndicator();
                              }
                              return MyButton(
                                onPressed: () {
                                  customerController.addCustomer(
                                    CustomerEntity(
                                      mob: mob.text.trim(),
                                      name: name.text.trim(),
                                      businessName: businessName.text.trim(),
                                      gstNo: gstNo.text.trim(),
                                      address: address.text.trim(),
                                    ),
                                  );
                                },
                                child: Text('Add'),
                              );
                            },
                          ),
                        ],
                      )
                    : SizedBox.shrink(),
              );
            },
          ),
        ],
      ),
    );
  }
}
