import 'package:just_audio/just_audio.dart';

class AudioCoordinator {
  AudioCoordinator({AudioPlayer? player}) : _player = player ?? AudioPlayer();
  final AudioPlayer _player; bool soundEnabled = true; bool narrationEnabled = true; bool _narrating = false;
  bool get isNarrating => _narrating;
  Future<void> playNarration(String asset) async { if (!soundEnabled || !narrationEnabled) return; await _player.stop(); _narrating = true; try { await _player.setAsset(asset); await _player.play(); } finally { _narrating = false; } }
  Future<void> playEffect(String asset) async { if (!soundEnabled || _narrating) return; await _player.stop(); await _player.setAsset(asset); await _player.play(); }
  Future<void> stop() async { _narrating = false; await _player.stop(); }
  Future<void> dispose() => _player.dispose();
}
