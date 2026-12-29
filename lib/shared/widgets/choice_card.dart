import 'package:flutter/material.dart';

import 'accessible_action.dart';

class ChoiceCard extends StatelessWidget {
  const ChoiceCard({
    super.key,
    required this.label,
    required this.onTap,
    this.selected = false,
  });
  final String label;
  final VoidCallback onTap;
  final bool selected;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(8),
    child: AccessibleAction(
      label: label,
      onPressed: onTap,
      child: Card(
        color: selected ? Colors.green.shade100 : null,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(label, textAlign: TextAlign.center),
          ),
        ),
      ),
    ),
  );
}
