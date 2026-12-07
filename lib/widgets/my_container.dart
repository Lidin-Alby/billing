import 'package:flutter/material.dart';

class MyContainer extends StatelessWidget {
  const MyContainer({super.key, required this.child, this.padding});
  final Widget child;
  final Padding? padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: .all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        borderRadius: .circular(12),
        border: Border.all(color: Theme.of(context).colorScheme.secondary),
      ),
      child: child,
    );
  }
}
