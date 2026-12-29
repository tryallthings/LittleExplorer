import 'package:flutter/material.dart';
import '../animal_discovery/animal_discovery_screen.dart';
class FindMatchScreen extends StatelessWidget { const FindMatchScreen({super.key}); @override Widget build(context) => const GameShell(title: 'Tìm cặp giống nhau', prompt: 'Con vật nào giống với mèo?', choices: ['Mèo', 'Chó', 'Vịt']); }
