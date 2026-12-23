import 'package:speakdaily/product/utils/constants/app_constants.dart';

enum RemoteConfigKey {
  chatModel('gemini_chat_model', AppConstants.defaultChatModel),
  feedbackModel('gemini_feedback_model', AppConstants.defaultFeedbackModel),
  fallbackModel('gemini_fallback_model', AppConstants.defaultFallbackModel),
  chatThinkingLevel(
    'gemini_chat_thinking_level',
    AppConstants.defaultChatThinkingLevel,
  ),
  voiceModel('gemini_tts_model', AppConstants.defaultVoiceModel),
  voiceName('gemini_tts_voice', AppConstants.defaultVoiceName);

  new(this.key, this.defaultValue);

  final String key;
  final String defaultValue;

  static Map<String, Object> get defaults => {
    for (final entry in values) entry.key: entry.defaultValue,
  };
}
