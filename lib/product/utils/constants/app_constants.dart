final class AppConstants {
  const new _();

  static const appName = 'SpeakDaily';

  static const maxUserTurnsPerSession = 20;
  static const maxUserTextLength = 500;
  static const dailyGoalMinutes = 10;

  static const minPasswordLength = 8;
  static const maxDisplayNameLength = 40;

  static const speechLocaleId = 'en_US';
  static const ttsLanguage = 'en-US';
  static const ttsRateMobile = 0.45;
  static const ttsRateWeb = 0.9;
  static const ttsPitch = 1.0;
  static const ttsVoiceLoadAttempts = 8;
  static const List<String> ttsPreferredVoiceHints = [
    'natural',
    'neural',
    'online',
    'network',
    'google',
    'premium',
    'enhanced',
  ];

  static const defaultChatModel = 'gemini-3.5-flash-lite';
  static const defaultFeedbackModel = 'gemini-3.5-flash-lite';
  static const defaultFallbackModel = 'gemini-3.5-flash';
  static const defaultChatThinkingLevel = 'low';
  static const defaultVoiceModel = 'gemini-3.1-flash-tts-preview';
  static const defaultVoiceName = 'Kore';
  static const deviceVoiceModel = 'device';
  static const voiceSampleRate = 24000;
  static const voiceBufferSeconds = 0.3;
  static const partnerTemperature = 0.8;
  static const coachTemperature = 0.2;

  static const soundLevelMinSeed = -2.0;
  static const soundLevelMaxSeed = 10.0;
}
