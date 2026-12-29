import 'package:flutter_test/flutter_test.dart';
import 'package:little_explorer/core/audio/audio_coordinator.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('settings can mute child-facing audio', () async {
    final audio = AudioCoordinator();
    audio.soundEnabled = false;
    await audio.playNarration('assets/audio/missing.mp3');
    expect(audio.isNarrating, isFalse);
    await audio.dispose();
  });
}
