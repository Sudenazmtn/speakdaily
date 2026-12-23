import 'package:speakdaily/product/utils/constants/app_ai_constants.dart';

enum RemoteConfigKey {
  chatModel('gemini_chat_model', AppAiConstants.defaultChatModel),
  feedbackModel('gemini_feedback_model', AppAiConstants.defaultFeedbackModel),
  fallbackModel('gemini_fallback_model', AppAiConstants.defaultFallbackModel),
  chatThinkingLevel(
    'gemini_chat_thinking_level',
    AppAiConstants.defaultChatThinkingLevel,
  ),
  voiceModel('gemini_tts_model', AppAiConstants.defaultVoiceModel),
  voiceName('gemini_tts_voice', AppAiConstants.defaultVoiceName);

  new(this.key, this.defaultValue);

  final String key;
  final String defaultValue;

  static Map<String, Object> get defaults => {
    for (final entry in values) entry.key: entry.defaultValue,
  };
}
