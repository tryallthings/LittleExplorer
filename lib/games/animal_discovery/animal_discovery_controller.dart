import '../../core/content/game_definitions.dart';

class AnimalDiscoveryController {
  AnimalDiscoveryController(this.config);
  final AnimalDiscoveryConfig config;
  String? selectedId;
  void tap(String id) {
    if (config.animalIds.contains(id)) selectedId = id;
  }
}
