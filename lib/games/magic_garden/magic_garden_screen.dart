import 'package:flutter/material.dart';

import '../../shared/widgets/accessible_action.dart';

class MagicGardenScreen extends StatefulWidget {
  const MagicGardenScreen({super.key});
  @override
  State<MagicGardenScreen> createState() => _MagicGardenScreenState();
}

class _MagicGardenScreenState extends State<MagicGardenScreen> {
  bool transformed = false;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Khu vườn phép thuật')),
    body: Center(
      child: AccessibleAction(
        label: 'Tưới cây',
        onPressed: () => setState(() => transformed = true),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Text(
              transformed ? 'Cây đã nở hoa!' : 'Chạm để tưới cây',
              style: const TextStyle(fontSize: 24),
            ),
          ),
        ),
      ),
    ),
  );
}
