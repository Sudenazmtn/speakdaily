import 'package:collection/collection.dart';
import 'package:firebase_ai/firebase_ai.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:speakdaily/product/utils/constants/app_ai_constants.dart';
import 'package:speakdaily/product/utils/constants/app_constants.dart';

part 'model_settings_model.freezed.dart';

@freezed
abstract class ModelSettingsModel with _$ModelSettingsModel {
  const factory({
    @Default(AppAiConstants.defaultChatModel) String chatModel,
    @Default(AppAiConstants.defaultFeedbackModel) String feedbackModel,
    @Default(AppAiConstants.defaultFallbackModel) String fallbackModel,
    ThinkingLevel? chatThinkingLevel,
    @Default(AppAiConstants.defaultVoiceModel) String voiceModel,
    @Default(AppAiConstants.defaultVoiceName) String voiceName,
  }) = _ModelSettingsModel;

  const new _();

  factory fallback() => ModelSettingsModel(
    chatThinkingLevel: parseThinkingLevel(
      AppAiConstants.defaultChatThinkingLevel,
    ),
  );

  bool get usesCloudVoice =>
      voiceModel.trim().toLowerCase() != AppAiConstants.deviceVoiceModel;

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
