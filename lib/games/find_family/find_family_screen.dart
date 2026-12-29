import 'package:flutter/material.dart';

import '../../shared/widgets/game_choice_screen.dart';

class FindFamilyScreen extends StatelessWidget {
  const FindFamilyScreen({super.key});
  @override
  Widget build(BuildContext context) => const GameChoiceScreen(
    title: 'Tìm gia đình',
    prompt: 'Ai là mẹ của con mèo?',
    choices: ['Mèo lớn', 'Chó', 'Vịt'],
    correctId: 'Mèo lớn',
  );
}
