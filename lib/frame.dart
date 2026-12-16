import 'package:billing_app/features/dashboard/presentation/screens/dashboard.dart';
import 'package:billing_app/features/inventory/presentation/screens/inventory.dart';
import 'package:billing_app/features/new_invoice/presentation/screens/new_invoice.dart';
import 'package:billing_app/nav_controller.dart';
import 'package:billing_app/shared/widgets/nav_button.dart';
import 'package:flutter/material.dart';

class Frame extends StatefulWidget {
  const Frame({super.key});

  @override
  State<Frame> createState() => _FrameState();
}

class _FrameState extends State<Frame> {
  bool isOpen = false;
  final List<Widget> screens = [Dashboard(), NewInvoice(), Inventory()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,
      body: SafeArea(
        bottom: false,
        child: Container(
          color: Theme.of(context).colorScheme.surface,
          child: Row(
            crossAxisAlignment: .start,
            children: [
              AnimatedContainer(
                // alignment: .centerRight,
                width: isOpen ? 200 : 68,
                duration: Duration(milliseconds: 200),
                child: Material(
                  color: Theme.of(context).colorScheme.primary,
                  shape: Border(
                    right: BorderSide(
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                  ),
                  child: ValueListenableBuilder(
                    valueListenable: navController.index,
                    builder: (context, value, child) {
                      return Column(
                        crossAxisAlignment: .start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: IconButton(
                              onPressed: () {
                                setState(() {
                                  isOpen = !isOpen;
                                });
                              },
                              icon: Icon(Icons.menu),
                            ),
                          ),

                          NavButton(
                            icon: (Icons.space_dashboard_outlined),
                            label: 'Dashboard',
                            isSelected: value == 0,
                            isOpen: isOpen,
                            onTap: () {
                              navController.changeIndex(0);
                            },
                          ),
                          NavButton(
                            icon: (Icons.receipt_outlined),
                            label: 'New Invoice',
                            isSelected: value == 1,
                            isOpen: isOpen,
                            onTap: () {
                              navController.changeIndex(1);
                            },
                          ),
                          NavButton(
                            icon: (Icons.warehouse_outlined),
                            label: 'Inventory',
                            isSelected: value == 2,
                            isOpen: isOpen,
                            onTap: () {
                              navController.changeIndex(2);
                            },
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    SizedBox(
                      width: .infinity,
                      child: Container(
                        padding: .fromLTRB(16, 12, 12, 16),
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: Theme.of(context).colorScheme.secondary,
                            ),
                          ),
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        child: Text(
                          'RJ Marketing',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onPrimary,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: ValueListenableBuilder(
                        valueListenable: navController.index,
                        builder: (context, value, child) {
                          return IndexedStack(index: value, children: screens);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
