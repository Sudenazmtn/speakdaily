import 'package:speakdaily/product/utils/constants/app_speech_constants.dart';

abstract final class VoiceSelector {
  static Map<String, String>? pick(List<Object?> rawVoices) {
    Map<String, String>? best;
    var bestScore = 0;
    for (final raw in rawVoices) {
      if (raw is! Map) continue;
      final name = '${raw[AppSpeechConstants.voiceNameKey] ?? ''}';
      final locale = '${raw[AppSpeechConstants.voiceLocaleKey] ?? ''}';
      final score = _score(
        name,
        locale,
        '${raw[AppSpeechConstants.voiceQualityKey] ?? ''}',
      );
      if (score > bestScore) {
        bestScore = score;
        best = {
          AppSpeechConstants.voiceNameKey: name,
          AppSpeechConstants.voiceLocaleKey: locale,
        };
      }
    }
    return best;
  }

  static int _score(String name, String locale, String quality) {
    final normalizedLocale = locale.toLowerCase().replaceAll('_', '-');
    final preferred = AppSpeechConstants.ttsLanguage.toLowerCase();
    final language = preferred.split('-').first;
    final localeScore = normalizedLocale == preferred
        ? AppSpeechConstants.preferredLocaleScore
        : normalizedLocale.startsWith(language)
        ? AppSpeechConstants.englishLocaleScore
        : 0;
    if (localeScore == 0 || name.isEmpty) return 0;
    final lowerName = name.toLowerCase();
    final hints = AppSpeechConstants.ttsPreferredVoiceHints.where(
      lowerName.contains,
    );
    final enhanced =
        quality.toLowerCase() == AppSpeechConstants.enhancedVoiceQuality
        ? 1
        : 0;
    return localeScore +
        (hints.length + enhanced) * AppSpeechConstants.voiceHintScore;
  }
}
