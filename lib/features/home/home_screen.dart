import 'package:flutter/material.dart';

import 'activity_entry.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Vườn Kỳ Diệu'),
      actions: [
        IconButton(
          tooltip: 'Khu vực người chăm sóc',
          onPressed: () => Navigator.pushNamed(context, '/parent'),
          icon: const Icon(Icons.lock_outline),
        ),
      ],
    ),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'Chào bé và Mầm!',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 12),
        const ActivityEntry(
          title: 'Khám phá các con vật',
          route: '/animal-discovery',
          icon: Icons.pets,
        ),
        const ActivityEntry(
          title: 'Tìm cặp giống nhau',
          route: '/find-match',
          icon: Icons.extension,
        ),
        const ActivityEntry(
          title: 'Cho bạn ăn',
          route: '/feed-friends',
          icon: Icons.restaurant,
        ),
        const ActivityEntry(
          title: 'Tìm gia đình',
          route: '/find-family',
          icon: Icons.family_restroom,
        ),
        const ActivityEntry(
          title: 'Khu vườn phép thuật',
          route: '/magic-garden',
          icon: Icons.local_florist,
        ),
      ],
    ),
  );
}
