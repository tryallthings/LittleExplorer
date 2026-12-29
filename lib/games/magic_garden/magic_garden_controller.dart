import '../../core/content/game_definitions.dart';

class MagicGardenController {
  MagicGardenController(this.config);
  final GardenConfig config;
  bool transformed = false;
  void tap() => transformed = true;
}
