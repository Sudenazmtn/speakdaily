import 'package:speakdaily/product/init/config/app_runtime.dart';
import 'package:speakdaily/product/init/di/di_manager.dart';
import 'package:speakdaily/product/init/firebase/firebase_initializer.dart';

abstract final class AppBootstrapper {
  static Future<AppRuntime> prepare() async {
    final demoReason = await FirebaseInitializer.initialize();
    return demoReason == null
        ? const AppRuntime.live()
        : AppRuntime.demo(demoReason);
  }

  static Future<void> start() async {
    if (DIManager.runtime.isDemo) return;
    await Future.wait([_signIn(), _loadModelSettings()]);
  }

  static Future<void> _signIn() async {
    try {
      final userId = await DIManager.authService.ensureSignedIn();
      DIManager.errorReporter.setUserId(userId);
    } on Object catch (e, st) {
      DIManager.errorReporter.recordError(e, st, reason: 'Bootstrap.signIn');
    }
  }

  static Future<void> _loadModelSettings() async {
    try {
      await DIManager.remoteConfigService.activate();
    } on Object catch (e, st) {
      DIManager.errorReporter.recordError(
        e,
        st,
        reason: 'Bootstrap.remoteConfig',
      );
    }
  }
}
