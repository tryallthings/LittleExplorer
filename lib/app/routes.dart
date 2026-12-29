import 'package:flutter/material.dart';

import '../features/home/home_screen.dart';
import '../features/parent_area/parent_area_screen.dart';
import '../features/parent_area/parent_gate_view.dart';
import '../games/animal_discovery/animal_discovery_screen.dart';
import '../games/find_match/find_match_screen.dart';
import '../games/feed_friends/feed_friends_screen.dart';
import '../games/find_family/find_family_screen.dart';
import '../games/magic_garden/magic_garden_screen.dart';

class AppRoutes {
  static Route<dynamic> onGenerate(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case '/parent':
        return MaterialPageRoute(
          builder: (context) => ParentGateView(
            onEntered: () =>
                Navigator.of(context).pushReplacementNamed('/parent-area'),
          ),
        );
      case '/parent-area':
        return MaterialPageRoute(builder: (_) => const ParentAreaScreen());
      case '/animal-discovery':
        return MaterialPageRoute(builder: (_) => const AnimalDiscoveryScreen());
      case '/find-match':
        return MaterialPageRoute(builder: (_) => const FindMatchScreen());
      case '/feed-friends':
        return MaterialPageRoute(builder: (_) => const FeedFriendsScreen());
      case '/find-family':
        return MaterialPageRoute(builder: (_) => const FindFamilyScreen());
      case '/magic-garden':
        return MaterialPageRoute(builder: (_) => const MagicGardenScreen());
      default:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
    }
  }
}
