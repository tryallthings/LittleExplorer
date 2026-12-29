import 'package:flutter/material.dart';

class SessionReminderView extends StatelessWidget {
  const SessionReminderView({super.key, required this.onStop});
  final VoidCallback onStop;
  @override
  Widget build(BuildContext context) => Card(
    child: ListTile(
      title: const Text('Phiên chơi đã đến điểm dừng tự nhiên.'),
      subtitle: const Text('Có thể dừng sau khi phản hồi hiện tại hoàn tất.'),
      trailing: TextButton(onPressed: onStop, child: const Text('Dừng')),
    ),
  );
}
