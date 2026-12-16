import 'package:flutter/material.dart';

class MyContainer extends StatelessWidget {
  const MyContainer({super.key, required this.child, this.padding});
  final Widget child;
  final Padding? padding;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).colorScheme.primary,
      shape: RoundedRectangleBorder(
        borderRadius: .circular(12),
        side: BorderSide(color: Theme.of(context).colorScheme.secondary),
      ),
      child: Padding(padding: const EdgeInsets.all(24), child: child),
    );
  }
}
