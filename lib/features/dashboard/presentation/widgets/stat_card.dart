import 'package:flutter/material.dart';

class StatCard extends StatelessWidget {
  const StatCard({
    super.key,
    required this.iconColor,
    required this.iconBackgroundColor,
    required this.heading,
    required this.stat,
    required this.icon,
  });
  final Color iconColor;
  final Color iconBackgroundColor;
  final String heading;
  final String stat;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: .all(24),
      width: 250,
      height: 175,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        borderRadius: .circular(12),
        border: Border.all(color: Theme.of(context).colorScheme.secondary),
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Container(
            padding: .all(4),
            decoration: BoxDecoration(
              color: iconBackgroundColor,
              borderRadius: .circular(8),
            ),

            child: Icon(icon, size: 32, color: iconColor),
          ),
          Spacer(),
          Text(
            heading,
            style: TextStyle(color: Color(0xff737373), fontSize: 12),
          ),
          SizedBox(height: 6),
          Text(stat, style: TextStyle(fontWeight: .bold, fontSize: 28)),
        ],
      ),
    );
  }
}
