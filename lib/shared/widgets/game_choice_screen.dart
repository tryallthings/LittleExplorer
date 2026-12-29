import 'package:flutter/material.dart';

import 'choice_card.dart';
import 'feedback_view.dart';

class GameChoiceScreen extends StatefulWidget {
  const GameChoiceScreen({
    super.key,
    required this.title,
    required this.prompt,
    required this.choices,
    required this.correctId,
  });
  final String title;
  final String prompt;
  final List<String> choices;
  final String correctId;
  @override
  State<GameChoiceScreen> createState() => _GameChoiceScreenState();
}

class _GameChoiceScreenState extends State<GameChoiceScreen> {
  String? selected;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(widget.title)),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(widget.prompt, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        for (final choice in widget.choices)
          ChoiceCard(
            label: choice,
            selected: selected == choice,
            onTap: () => setState(() => selected = choice),
          ),
        FeedbackView(
          message: selected == null
              ? null
              : (selected == widget.correctId
                    ? 'Đúng rồi, giỏi lắm!'
                    : 'Mình thử lại nhé.'),
        ),
      ],
    ),
  );
}
