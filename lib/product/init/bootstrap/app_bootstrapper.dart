import 'package:speakdaily/product/init/config/app_runtime.dart';
import 'package:speakdaily/product/init/di/di_manager.dart';
import 'package:speakdaily/product/init/firebase/firebase_initializer.dart';
import 'package:speakdaily/product/utils/constants/app_log_tags.dart';

abstract final class AppBootstrapper {
  static Future<AppRuntime> prepare() async {
    final demoReason = await FirebaseInitializer.initialize();
    return demoReason == null
        ? const AppRuntime.live()
        : AppRuntime.demo(demoReason);
  }

  static Future<void> start() async {
    await Future.wait([
      DIManager.authCubit.ready,
      if (!DIManager.runtime.isDemo) _loadModelSettings(),
    ]);
  }

  static Future<void> _loadModelSettings() async {
    try {
      await DIManager.remoteConfigService.activate();
    } on Object catch (e, st) {
      DIManager.errorReporter.recordError(
        e,
        st,
        reason: AppLogTags.bootstrapRemoteConfig,
      );
    }
  }
}
