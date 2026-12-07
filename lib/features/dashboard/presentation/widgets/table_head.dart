import 'package:flutter/material.dart';

class TableHead extends StatelessWidget {
  const TableHead({super.key, required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextStyle(
        color: Color(0xff90A1B9),
        fontWeight: .w600,
        fontSize: 12,
      ),
    );
  }
}
