import 'package:speakdaily/product/utils/error/conversation_exception.dart';

abstract final class SpeechErrorMapper {
  static ConversationError? fromCode(String code) => switch (code) {
    'not-allowed' ||
    'audio-capture' ||
    'error_permission' ||
    'error_audio_error' ||
    'error_speech_recognizer_request_not_authorized' =>
      ConversationError.microphoneUnavailable,
    'service-not-allowed' ||
    'language-not-supported' ||
    'error_language_not_supported' ||
    'error_language_unavailable' ||
    'error_speech_recognizer_disabled' => ConversationError.speechUnavailable,
    _ => null,
  };
}
