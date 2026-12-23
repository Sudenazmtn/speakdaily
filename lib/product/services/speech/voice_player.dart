import 'package:flutter/foundation.dart';

abstract interface class VoicePlayer {
  Future<void> play(
    Stream<Uint8List> chunks, {
    required VoidCallback onStart,
  });

  Future<void> stop();
}
