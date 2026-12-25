import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'web_bridge.dart';

/// Plays playful, low-latency sound effects via Android SoundPool or Web Audio.
class SoundEffectsService {
  SoundEffectsService({MethodChannel? channel})
      : _channel = channel ?? const MethodChannel('com.colorspin/sound');

  final MethodChannel _channel;
  bool _isMuted = false;

  bool get isMuted => _isMuted;

  void setMuted(bool muted) {
    _isMuted = muted;
  }

  void toggleMuted() {
    _isMuted = !_isMuted;
  }

  /// Plays the playful "fush!" paint-splash sound effect.
  Future<void> playFushSound() async {
    if (_isMuted) return;
    if (kIsWeb) {
      playWebFushSound();
      return;
    }
    try {
      await _channel.invokeMethod<void>('playFush');
    } on MissingPluginException {
      // Safe no-op in widget tests or non-Android hosts.
    }
  }
}
