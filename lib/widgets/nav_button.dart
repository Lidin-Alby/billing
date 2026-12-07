import 'package:flutter/material.dart';

class NavButton extends StatelessWidget {
  const NavButton({
    super.key,
    required this.icon,
    required this.isSelected,
    required this.label,
    required this.isOpen,
    required this.onTap,
  });
  final IconData icon;
  final bool isSelected;
  final String label;
  final bool isOpen;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 10),
      child: InkWell(
        borderRadius: .circular(8),
        onTap: onTap,
        child: Ink(
          padding: .all(12),
          // margin: .all(8),
          decoration: BoxDecoration(
            color: isSelected ? Theme.of(context).colorScheme.tertiary : null,
            borderRadius: .circular(8),
          ),
          child: Row(
            // spacing: 12,
            children: [
              Icon(
                icon,
                color: isSelected
                    ? Theme.of(context).colorScheme.onPrimary
                    : null,
                // size: 28,
              ),
              if (isOpen)
                Expanded(
                  child: AnimatedOpacity(
                    duration: Duration(milliseconds: 200),
                    opacity: isOpen ? 1 : 0,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 12.0),
                      child: Text(
                        overflow: TextOverflow.clip,
                        softWrap: false,
                        // maxLines: 1,
                        label,
                        style: TextStyle(
                          color: isSelected
                              ? Theme.of(context).colorScheme.onPrimary
                              : null,
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
