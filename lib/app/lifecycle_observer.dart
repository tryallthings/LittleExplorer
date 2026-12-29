import 'package:flutter/widgets.dart';

import '../core/audio/audio_coordinator.dart';
import '../core/interaction/session_controller.dart';

class AppLifecycleObserver extends WidgetsBindingObserver {
  AppLifecycleObserver(this.audio, this.session);
  final AudioCoordinator audio;
  final SessionController session;
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      session.resume(DateTime.now());
    } else {
      audio.stop();
      session.pause(DateTime.now());
    }
  }
}
