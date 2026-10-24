import 'package:speakdaily/product/utils/constants/app_constants.dart';

abstract final class VoiceSelector {
  static const _nameKey = 'name';
  static const _localeKey = 'locale';
  static const _qualityKey = 'quality';
  static const _enhancedQuality = 'enhanced';
  static const _preferredLocaleScore = 100;
  static const _englishLocaleScore = 50;
  static const _hintScore = 10;

  static Map<String, String>? pick(List<Object?> rawVoices) {
    Map<String, String>? best;
    var bestScore = 0;
    for (final raw in rawVoices) {
      if (raw is! Map) continue;
      final name = '${raw[_nameKey] ?? ''}';
      final locale = '${raw[_localeKey] ?? ''}';
      final score = _score(name, locale, '${raw[_qualityKey] ?? ''}');
      if (score > bestScore) {
        bestScore = score;
        best = {_nameKey: name, _localeKey: locale};
      }
    }
    return best;
  }

  static int _score(String name, String locale, String quality) {
    final normalizedLocale = locale.toLowerCase().replaceAll('_', '-');
    final preferred = AppConstants.ttsLanguage.toLowerCase();
    final language = preferred.split('-').first;
    final localeScore = normalizedLocale == preferred
        ? _preferredLocaleScore
        : normalizedLocale.startsWith(language)
        ? _englishLocaleScore
        : 0;
    if (localeScore == 0 || name.isEmpty) return 0;
    final lowerName = name.toLowerCase();
    final hints = AppConstants.ttsPreferredVoiceHints.where(lowerName.contains);
    final enhanced = quality.toLowerCase() == _enhancedQuality ? 1 : 0;
    return localeScore + (hints.length + enhanced) * _hintScore;
  }
}
