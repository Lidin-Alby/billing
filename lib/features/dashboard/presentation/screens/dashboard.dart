import 'package:billing_app/features/dashboard/presentation/widgets/stat_card.dart';
import 'package:billing_app/features/dashboard/presentation/widgets/table_head.dart';
import 'package:billing_app/nav_controller.dart';
import 'package:flutter/material.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(48.0),
      child: Column(
        spacing: 12,
        crossAxisAlignment: .start,
        children: [
          // SizedBox(height: 20),
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Text(
                'Dashboard',
                style: TextStyle(fontSize: 28, fontWeight: .bold),
              ),
              ElevatedButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.onPrimary,
                  foregroundColor: Theme.of(context).colorScheme.primary,
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: .circular(8)),
                ),
                onPressed: () {
                  navController.changeIndex(1);
                },
                icon: Icon(Icons.add_rounded),
                label: Text('New Invoice'),
              ),
            ],
          ),
          StatCard(
            iconColor: Color(0xff009966),
            iconBackgroundColor: Color(0xffECFDF5),
            heading: 'Revenue Today',
            stat: '₹30,000',
            icon: Icons.monetization_on_outlined,
          ),
          SizedBox(),
          Container(
            // padding: .only(bottom: 24), //may remove
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
              borderRadius: .circular(12),
              border: Border.all(
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
            child: Column(
              children: [
                Padding(
                  padding: .symmetric(horizontal: 24, vertical: 12),
                  child: Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Text(
                        'RECENT INVOICES',
                        style: TextStyle(fontWeight: .w600, fontSize: 14),
                      ),
                      TextButton(
                        style: TextButton.styleFrom(
                          foregroundColor: Theme.of(
                            context,
                          ).colorScheme.onPrimary,
                        ),
                        onPressed: () {},
                        child: Text('View All'),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: .symmetric(horizontal: 24, vertical: 12),
                  decoration: BoxDecoration(
                    color: Color(0xffFBFCFD),
                    border: .symmetric(
                      horizontal: BorderSide(
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(flex: 2, child: TableHead(label: 'INVOICE')),
                      Expanded(flex: 3, child: TableHead(label: 'CLIENT')),
                      Expanded(child: TableHead(label: 'AMOUNT')),
                      Expanded(child: TableHead(label: 'DATE')),
                      Expanded(child: TableHead(label: 'ACTION')),
                    ],
                  ),
                ),
                Padding(
                  padding: .symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      Padding(
                        padding: .symmetric(vertical: 12),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: Text(
                                'INVOICE',
                                style: TextStyle(fontSize: 12),
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Text(
                                'CLIENT',
                                style: TextStyle(fontSize: 12),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                'AMOUNT',
                                style: TextStyle(fontSize: 12),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                'DATE',
                                style: TextStyle(fontSize: 12),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                'ACTION',
                                style: TextStyle(fontSize: 12),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
