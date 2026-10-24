import 'package:flutter/foundation.dart';

typedef SpeechResultCallback = void Function(
  String text, {
  required bool isFinal,
});

abstract interface class SpeechService {
  ValueListenable<double> get soundLevel;

  bool get isRecognitionAvailable;

  Future<bool> initialize();

  Future<void> listen({
    required SpeechResultCallback onResult,
    required VoidCallback onDone,
  });

  Future<void> stopListening();

  Future<void> speak(String text);

  Future<void> stopSpeaking();

  Future<void> stopAll();
}
