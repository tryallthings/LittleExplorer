import 'package:flutter/material.dart';

import '../../shared/widgets/game_choice_screen.dart';

class FindMatchScreen extends StatelessWidget {
  const FindMatchScreen({super.key});
  @override
  Widget build(BuildContext context) => const GameChoiceScreen(
    title: 'Tìm cặp giống nhau',
    prompt: 'Con vật nào giống với mèo?',
    choices: ['Mèo', 'Chó', 'Vịt'],
    correctId: 'Mèo',
  );
}
