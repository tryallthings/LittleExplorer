import 'package:flutter/material.dart';

import '../../shared/widgets/game_choice_screen.dart';

class FeedFriendsScreen extends StatelessWidget {
  const FeedFriendsScreen({super.key});
  @override
  Widget build(BuildContext context) => const GameChoiceScreen(
    title: 'Cho bạn ăn',
    prompt: 'Bạn thỏ muốn ăn gì?',
    choices: ['Cà rốt', 'Quả táo', 'Cái lá'],
    correctId: 'Cà rốt',
  );
}
