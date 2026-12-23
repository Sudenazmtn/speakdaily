import 'package:flutter/foundation.dart';
import 'package:speakdaily/product/utils/error/conversation_exception.dart';

typedef SpeechResultCallback = void Function(
  String text, {
  required bool isFinal,
});

abstract interface class SpeechService {
  ValueListenable<double> get soundLevel;

  Future<bool> initialize();

  Future<void> listen({
    required SpeechResultCallback onResult,
    required VoidCallback onDone,
    required ValueChanged<ConversationError> onError,
  });

  Future<void> stopListening();

  Future<void> speak(String text);

  Future<void> stopSpeaking();

  Future<void> stopAll();
}
