import 'package:flutter/material.dart';
import '../animal_discovery/animal_discovery_screen.dart';
class FeedFriendsScreen extends StatelessWidget { const FeedFriendsScreen({super.key}); @override Widget build(context) => const GameShell(title: 'Cho bạn ăn', prompt: 'Bạn thỏ muốn ăn gì?', choices: ['Cà rốt', 'Quả táo', 'Cái lá']); }
