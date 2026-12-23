import 'package:flutter/foundation.dart';
import 'package:speakdaily/product/init/di/di_manager.dart';
import 'package:speakdaily/product/services/speech/speech_service.dart';
import 'package:speakdaily/product/utils/constants/app_log_tags.dart';
import 'package:speakdaily/product/utils/error/conversation_exception.dart';

final class ConversationVoice {
  final SpeechService _speech = DIManager.speechService;

  ValueListenable<double> get soundLevel => _speech.soundLevel;

  Future<void> prepare() =>
      _bestEffort(_speech.initialize, AppLogTags.conversationSpeech);

  Future<void> say(String text) =>
      _bestEffort(() => _speech.speak(text), AppLogTags.conversationSpeak);

  Future<void> silence() =>
      _bestEffort(_speech.stopAll, AppLogTags.conversationStop);

  Future<void> interrupt() => _speech.stopSpeaking();

  Future<void> stopListening() => _speech.stopListening();

  Future<void> listen({
    required SpeechResultCallback onResult,
    required VoidCallback onDone,
    required ValueChanged<ConversationError> onError,
  }) => _speech.listen(onResult: onResult, onDone: onDone, onError: onError);

  Future<void> _bestEffort(
    Future<void> Function() action,
    String reason,
  ) async {
    try {
      await action();
    } on Object catch (e, st) {
      DIManager.errorReporter.recordError(e, st, reason: reason);
    }
  }
}
