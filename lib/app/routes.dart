import 'package:flutter/material.dart';

import '../features/home/home_screen.dart';
import '../features/parent_area/parent_area_screen.dart';
import '../features/parent_area/parent_gate_view.dart';
import '../core/interaction/session_controller.dart';
import '../games/animal_discovery/animal_discovery_screen.dart';
import '../games/find_match/find_match_screen.dart';
import '../games/feed_friends/feed_friends_screen.dart';
import '../games/find_family/find_family_screen.dart';
import '../games/magic_garden/magic_garden_screen.dart';

class AppRoutes {
  static final sessionController = SessionController();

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
        return MaterialPageRoute(
          builder: (_) =>
              ParentAreaScreen(sessionController: sessionController),
        );
      case '/animal-discovery':
        return _childRoute('animal_discovery', const AnimalDiscoveryScreen());
      case '/find-match':
        return _childRoute('find_match', const FindMatchScreen());
      case '/feed-friends':
        return _childRoute('feed_friends', const FeedFriendsScreen());
      case '/find-family':
        return _childRoute('find_family', const FindFamilyScreen());
      case '/magic-garden':
        return _childRoute('magic_garden', const MagicGardenScreen());
      default:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
    }
  }

  static MaterialPageRoute<dynamic> _childRoute(
    String activityId,
    Widget child,
  ) {
    sessionController.startActivity(activityId, DateTime.now());
    return MaterialPageRoute(builder: (_) => child);
  }
}
