import 'package:just_audio/just_audio.dart';

class AudioCoordinator {
  AudioCoordinator({AudioPlayer? player}) : _player = player ?? AudioPlayer();
  final AudioPlayer _player;
  bool soundEnabled = true;
  bool narrationEnabled = true;
  bool _narrating = false;
  int _request = 0;
  bool get isNarrating => _narrating;
  Future<void> playNarration(String asset) async {
    if (!soundEnabled || !narrationEnabled) return;
    final request = ++_request;
    await _player.stop();
    if (request != _request) return;
    _narrating = true;
    try {
      await _player.setAsset(asset);
      if (request == _request) await _player.play();
    } catch (_) {
      /* Missing media is a visual fallback. */
    } finally {
      if (request == _request) _narrating = false;
    }
  }

  Future<void> playEffect(String asset) async {
    if (!soundEnabled || _narrating) return;
    final request = ++_request;
    try {
      await _player.stop();
      if (request == _request) {
        await _player.setAsset(asset);
        await _player.play();
      }
    } catch (_) {}
  }

  Future<void> stop() async {
    _request++;
    _narrating = false;
    await _player.stop();
  }

  Future<void> dispose() => _player.dispose();
}
