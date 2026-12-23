final class AppDurations {
  const new _();

  static const fast = Duration(milliseconds: 180);
  static const medium = Duration(milliseconds: 350);
  static const slow = Duration(milliseconds: 600);
  static const pageTransition = Duration(milliseconds: 320);
  static const pageTransitionReverse = Duration(milliseconds: 260);
  static const snackBar = Duration(seconds: 4);
  static const staggerStep = Duration(milliseconds: 70);
  static const goalFill = Duration(milliseconds: 1400);
  static const blobMorph = Duration(milliseconds: 800);

  static const auroraCycle = Duration(seconds: 18);
  static const orbCycle = Duration(seconds: 6);
  static const waveCycle = Duration(seconds: 4);
  static const rippleCycle = Duration(milliseconds: 1800);

  static const authReadyTimeout = Duration(seconds: 5);
  static const brandWave = Duration(milliseconds: 2400);
  static const heroPulse = Duration(milliseconds: 2400);
  static const speechPause = Duration(seconds: 3);
  static const chatReplyTimeout = Duration(seconds: 10);
  static const feedbackTimeout = Duration(seconds: 30);
  static const voiceChunkTimeout = Duration(seconds: 8);
  static const ttsVoiceLoadRetry = Duration(milliseconds: 250);
  static const speechListenLimit = Duration(seconds: 45);
  static const demoReplyLatency = Duration(milliseconds: 900);
  static const remoteConfigFetchTimeout = Duration(seconds: 10);
  static const remoteConfigMinFetchDebug = Duration(minutes: 1);
  static const remoteConfigMinFetchRelease = Duration(hours: 1);
}
