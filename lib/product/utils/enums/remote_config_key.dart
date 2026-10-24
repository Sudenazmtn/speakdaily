import 'package:speakdaily/product/utils/constants/app_constants.dart';

enum RemoteConfigKey {
  chatModel('gemini_chat_model', AppConstants.defaultGeminiModel),
  feedbackModel('gemini_feedback_model', AppConstants.defaultGeminiModel),
  chatThinkingLevel(
    'gemini_chat_thinking_level',
    AppConstants.defaultChatThinkingLevel,
  );

  new(this.key, this.defaultValue);

  final String key;
  final String defaultValue;

  static Map<String, Object> get defaults => {
    for (final entry in values) entry.key: entry.defaultValue,
  };
}
