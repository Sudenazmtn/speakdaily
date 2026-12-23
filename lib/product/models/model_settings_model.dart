import 'package:collection/collection.dart';
import 'package:firebase_ai/firebase_ai.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:speakdaily/product/utils/constants/app_constants.dart';

part 'model_settings_model.freezed.dart';

@freezed
abstract class ModelSettingsModel with _$ModelSettingsModel {
  const factory({
    @Default(AppConstants.defaultChatModel) String chatModel,
    @Default(AppConstants.defaultFeedbackModel) String feedbackModel,
    @Default(AppConstants.defaultFallbackModel) String fallbackModel,
    ThinkingLevel? chatThinkingLevel,
    @Default(AppConstants.defaultVoiceModel) String voiceModel,
    @Default(AppConstants.defaultVoiceName) String voiceName,
  }) = _ModelSettingsModel;

  const new _();

  factory fallback() => ModelSettingsModel(
    chatThinkingLevel: parseThinkingLevel(
      AppConstants.defaultChatThinkingLevel,
    ),
  );

  bool get usesCloudVoice =>
      voiceModel.trim().toLowerCase() != AppConstants.deviceVoiceModel;

  String? backupFor(String model) =>
      [fallbackModel, feedbackModel, chatModel].firstWhereOrNull(
        (candidate) => candidate != model,
      );

  static ThinkingLevel? parseThinkingLevel(String value) {
    final normalized = value.trim().toLowerCase();
    for (final level in ThinkingLevel.values) {
      if (level.name == normalized) return level;
    }
    return null;
  }
}
