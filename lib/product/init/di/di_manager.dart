import 'package:speakdaily/features/auth/cubit/auth_cubit.dart';
import 'package:speakdaily/product/init/config/app_runtime.dart';
import 'package:speakdaily/product/init/di/service_locator.dart';
import 'package:speakdaily/product/init/di/service_registration.dart';
import 'package:speakdaily/product/services/ai/conversation_ai_service.dart';
import 'package:speakdaily/product/services/auth/auth_service.dart';
import 'package:speakdaily/product/services/config/remote_config_service.dart';
import 'package:speakdaily/product/services/progress/progress_service.dart';
import 'package:speakdaily/product/services/session/session_service.dart';
import 'package:speakdaily/product/services/speech/speech_service.dart';
import 'package:speakdaily/product/utils/error/error_reporter.dart';

abstract final class DIManager {
  static Future<void> initialize(AppRuntime runtime) async {
    await getIt.reset();
    registerServices(getIt, runtime);
  }

  static AppRuntime get runtime => getIt<AppRuntime>();
  static ErrorReporter get errorReporter => getIt<ErrorReporter>();
  static AuthService get authService => getIt<AuthService>();
  static RemoteConfigService get remoteConfigService =>
      getIt<RemoteConfigService>();
  static SessionService get sessionService => getIt<SessionService>();
  static ProgressService get progressService => getIt<ProgressService>();
  static SpeechService get speechService => getIt<SpeechService>();

  static AuthCubit get authCubit => getIt<AuthCubit>();

  static ConversationAiService createConversationAi() =>
      getIt<ConversationAiService>();
}
