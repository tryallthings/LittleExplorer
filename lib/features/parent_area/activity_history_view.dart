import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/progress/activity_history_repository.dart';
import '../../core/progress/progress_models.dart';

class ActivityHistoryView extends StatefulWidget {
  const ActivityHistoryView({super.key});
  @override
  State<ActivityHistoryView> createState() => _ActivityHistoryViewState();
}

class _ActivityHistoryViewState extends State<ActivityHistoryView> {
  List<ActivityHistoryEntry> entries = const [];
  ActivityHistoryRepository? repository;
  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      repository = ActivityHistoryRepository(p);
      entries = repository!.load();
    });
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text('Lịch sử hoạt động', style: Theme.of(context).textTheme.titleLarge),
      for (final item in entries)
        ListTile(
          title: Text(item.activityId),
          subtitle: Text(item.played ? 'Đã bắt đầu chơi' : 'Đã mở'),
          trailing: Text('${item.openedAt.day}/${item.openedAt.month}'),
        ),
      OutlinedButton(
        onPressed: () async {
          await repository?.reset();
          if (mounted) setState(() => entries = const []);
        },
        child: const Text('Xóa lịch sử'),
      ),
    ],
  );
}
