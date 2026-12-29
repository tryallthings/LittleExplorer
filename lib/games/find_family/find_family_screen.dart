import 'package:flutter/material.dart';
import '../animal_discovery/animal_discovery_screen.dart';
class FindFamilyScreen extends StatelessWidget { const FindFamilyScreen({super.key}); @override Widget build(context) => const GameShell(title: 'Tìm gia đình', prompt: 'Ai là mẹ của con mèo?', choices: ['Mèo lớn', 'Chó', 'Vịt']); }
