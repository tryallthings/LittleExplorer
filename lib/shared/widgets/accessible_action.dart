import 'package:flutter/material.dart';

class AccessibleAction extends StatelessWidget {
  const AccessibleAction({
    super.key,
    required this.label,
    required this.onPressed,
    required this.child,
  });
  final String label;
  final VoidCallback onPressed;
  final Widget child;
  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: label,
    child: ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(20),
        child: child,
      ),
    ),
  );
}
