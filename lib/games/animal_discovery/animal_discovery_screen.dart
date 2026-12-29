import 'package:flutter/material.dart';

import '../../core/progress/activity_history_tracker.dart';

class GameShell extends StatefulWidget {
  const GameShell({
    super.key,
    required this.title,
    required this.prompt,
    required this.choices,
    this.activityId = 'animal_discovery',
  });
  final String title;
  final String prompt;
  final List<String> choices;
  final String activityId;
  @override
  State<GameShell> createState() => _GameShellState();
}

class _GameShellState extends State<GameShell> {
  String? message;
  late final ActivityHistoryTracker _history;
  @override
  void initState() {
    super.initState();
    _history = ActivityHistoryTracker(widget.activityId);
    _history.open().then((_) => _history.markPlayed());
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(widget.title)),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(widget.prompt, style: Theme.of(context).textTheme.titleLarge),
        ...widget.choices.map(
          (choice) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Semantics(
              button: true,
              label: choice,
              child: FilledButton.tonal(
                onPressed: () => setState(() => message = 'Đây là $choice!'),
                child: Text(choice, style: const TextStyle(fontSize: 22)),
              ),
            ),
          ),
        ),
        if (message != null)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              message!,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
      ],
    ),
  );
}

class AnimalDiscoveryScreen extends StatelessWidget {
  const AnimalDiscoveryScreen({super.key});
  @override
  Widget build(BuildContext context) => const GameShell(
    title: 'Khám phá các con vật',
    prompt: 'Bấm vào một con vật để nghe tên',
    choices: ['Mèo', 'Chó', 'Vịt', 'Thỏ', 'Cá'],
  );
}
