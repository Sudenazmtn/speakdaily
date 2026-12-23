import 'package:flutter_test/flutter_test.dart';
import 'package:speakdaily/product/services/speech/speech_error_mapper.dart';
import 'package:speakdaily/product/utils/error/conversation_exception.dart';

void main() {
  test('blocked microphone is reported on every platform', () {
    for (final code in [
      'not-allowed',
      'error_permission',
      'error_speech_recognizer_request_not_authorized',
    ]) {
      expect(
        SpeechErrorMapper.fromCode(code),
        ConversationError.microphoneUnavailable,
        reason: code,
      );
    }
  });

  test('silence is not treated as an error', () {
    for (final code in [
      'no-speech',
      'error_no_match',
      'error_speech_timeout',
    ]) {
      expect(SpeechErrorMapper.fromCode(code), isNull, reason: code);
    }
  });
}
