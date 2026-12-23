import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:speakdaily/features/auth/cubit/auth_cubit.dart';
import 'package:speakdaily/product/init/config/app_runtime.dart';
import 'package:speakdaily/product/services/ai/conversation_ai_service.dart';
import 'package:speakdaily/product/services/ai/demo_conversation_ai_service.dart';
import 'package:speakdaily/product/services/ai/gemini_conversation_ai_service.dart';
import 'package:speakdaily/product/services/ai/gemini_voice_service.dart';
import 'package:speakdaily/product/services/ai/voice_service.dart';
import 'package:speakdaily/product/services/auth/auth_service.dart';
import 'package:speakdaily/product/services/auth/firebase_auth_service.dart';
import 'package:speakdaily/product/services/auth/local_auth_service.dart';
import 'package:speakdaily/product/services/config/remote_config_service.dart';
import 'package:speakdaily/product/services/progress/firestore_progress_service.dart';
import 'package:speakdaily/product/services/progress/local_progress_service.dart';
import 'package:speakdaily/product/services/progress/progress_service.dart';
import 'package:speakdaily/product/services/session/firestore_session_service.dart';
import 'package:speakdaily/product/services/session/local_session_service.dart';
import 'package:speakdaily/product/services/session/session_service.dart';
import 'package:speakdaily/product/services/speech/device_speech_service.dart';
import 'package:speakdaily/product/services/speech/speech_service.dart';
import 'package:speakdaily/product/utils/error/console_error_reporter.dart';
import 'package:speakdaily/product/utils/error/crashlytics_error_reporter.dart';
import 'package:speakdaily/product/utils/error/error_reporter.dart';

void registerServices(GetIt getIt, AppRuntime runtime) {
  getIt
    ..registerSingleton<AppRuntime>(runtime)
    ..registerLazySingleton<SpeechService>(
      () => DeviceSpeechService(
        getIt<ErrorReporter>(),
        voice: _cloudVoice(getIt),
      ),
    );

  if (runtime.isDemo) {
    _registerDemo(getIt);
  } else {
    _registerLive(getIt);
  }

  getIt.registerLazySingleton<AuthCubit>(
    () => AuthCubit(getIt<AuthService>()),
    dispose: (cubit) => cubit.close(),
  );
}

void _registerDemo(GetIt getIt) {
  getIt
    ..registerLazySingleton<ErrorReporter>(ConsoleErrorReporter.new)
    ..registerLazySingleton<AuthService>(LocalAuthService.new)
    ..registerLazySingleton<SessionService>(LocalSessionService.new)
    ..registerLazySingleton<ProgressService>(LocalProgressService.new)
    ..registerFactory<ConversationAiService>(DemoConversationAiService.new);
}

void _registerLive(GetIt getIt) {
  getIt
    ..registerLazySingleton<ErrorReporter>(
      () => kIsWeb ? const ConsoleErrorReporter() : CrashlyticsErrorReporter(),
    )
    ..registerLazySingleton<AuthService>(FirebaseAuthService.new)
    ..registerLazySingleton<RemoteConfigService>(
      () => RemoteConfigService(getIt<ErrorReporter>()),
    )
    ..registerLazySingleton<SessionService>(
      () => FirestoreSessionService(getIt<AuthService>()),
    )
    ..registerLazySingleton<ProgressService>(
      () => FirestoreProgressService(getIt<AuthService>()),
    )
    ..registerFactory<ConversationAiService>(
      () => GeminiConversationAiService(
        getIt<RemoteConfigService>().modelSettings,
        getIt<ErrorReporter>(),
      ),
    )
    ..registerLazySingleton<VoiceService>(
      () => GeminiVoiceService(getIt<RemoteConfigService>().modelSettings),
    );
}

VoiceService? _cloudVoice(GetIt getIt) {
  if (!getIt.isRegistered<VoiceService>()) return null;
  final settings = getIt<RemoteConfigService>().modelSettings;
  return settings.usesCloudVoice ? getIt<VoiceService>() : null;
}
