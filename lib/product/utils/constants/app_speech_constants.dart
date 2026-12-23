final class AppSpeechConstants {
  const new _();

  static const speechLocaleId = 'en_US';
  static const soundLevelMinSeed = -2.0;
  static const soundLevelMaxSeed = 10.0;

  static const ttsLanguage = 'en-US';
  static const ttsRateMobile = 0.45;
  static const ttsRateWeb = 0.9;
  static const ttsPitch = 1.0;
  static const ttsVoiceLoadAttempts = 8;

  static const voiceNameKey = 'name';
  static const voiceLocaleKey = 'locale';
  static const voiceQualityKey = 'quality';
  static const enhancedVoiceQuality = 'enhanced';
  static const preferredLocaleScore = 100;
  static const englishLocaleScore = 50;
  static const voiceHintScore = 10;
  static const List<String> ttsPreferredVoiceHints = [
    'natural',
    'neural',
    'online',
    'network',
    'google',
    'premium',
    'enhanced',
  ];
}
