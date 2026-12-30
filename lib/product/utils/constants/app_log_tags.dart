final class AppLogTags {
  const new _();

  static const errorReporter = 'ErrorReporter';
  static const firebaseInitializer = 'FirebaseInitializer';

  static const recordedError = 'Recorded error';
  static const unhandledError = 'Unhandled error';
  static const firebaseNotConfigured = 'Firebase not configured';
  static const appCheckFailed = 'App Check failed';

  static const aiModelFallback = 'Ai.modelFallback';
  static const authChanges = 'Auth.changes';
  static const authSignOut = 'Auth.signOut';
  static const bootstrapRemoteConfig = 'Bootstrap.remoteConfig';
  static const conversationFinish = 'Conversation.finish';
  static const conversationOnMicPressed = 'Conversation.onMicPressed';
  static const conversationSave = 'Conversation.save';
  static const conversationSendTurn = 'Conversation.sendTurn';
  static const conversationSpeak = 'Conversation.speak';
  static const conversationSpeech = 'Conversation.speech';
  static const conversationStart = 'Conversation.start';
  static const conversationStop = 'Conversation.stop';
  static const historyLoad = 'History.load';
  static const homeLoad = 'Home.load';
  static const recorderOpen = 'Recorder.open';
  static const recorderWrite = 'Recorder.write';
  static const remoteConfigFetch = 'RemoteConfig.fetch';
  static const speechCloudVoice = 'Speech.cloudVoice';
  static const speechSelectVoice = 'Speech.selectVoice';

  static String authForm(String method) => 'AuthForm.$method';

  static String deviceVoice(String voice) => 'TTS voice: $voice';
}
