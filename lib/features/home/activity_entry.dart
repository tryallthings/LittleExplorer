import 'package:flutter/material.dart';

import '../../shared/widgets/accessible_action.dart';

class ActivityEntry extends StatelessWidget {
  const ActivityEntry({
    super.key,
    required this.title,
    required this.route,
    required this.icon,
  });
  final String title;
  final String route;
  final IconData icon;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(8),
    child: AccessibleAction(
      label: title,
      onPressed: () => Navigator.pushNamed(context, route),
      child: Card(
        child: ListTile(
          leading: Icon(icon, size: 40),
          title: Text(title, style: const TextStyle(fontSize: 20)),
        ),
      ),
    ),
  );
}
