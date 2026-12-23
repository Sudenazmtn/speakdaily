import 'dart:async';
import 'dart:developer' as developer;

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:speakdaily/app.dart';
import 'package:speakdaily/features/splash/view/splash_view.dart';
import 'package:speakdaily/product/init/bootstrap/app_bootstrapper.dart';
import 'package:speakdaily/product/init/di/di_manager.dart';
import 'package:speakdaily/product/init/di/service_locator.dart';
import 'package:speakdaily/product/init/localization/localization_manager.dart';
import 'package:speakdaily/product/utils/constants/app_log_tags.dart';
import 'package:speakdaily/product/utils/error/error_reporter.dart';

Future<void> main() async {
  await runZonedGuarded<Future<void>>(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      runApp(const SplashView());
      await EasyLocalization.ensureInitialized();

      final runtime = await AppBootstrapper.prepare();
      await DIManager.initialize(runtime);
      await DIManager.errorReporter.initialize();
      _registerGlobalErrorHandlers();
      await AppBootstrapper.start();

      runApp(const LocalizationManager(child: App()));
    },
    (error, stackTrace) {
      developer.log(
        AppLogTags.unhandledError,
        error: error,
        stackTrace: stackTrace,
      );
      if (getIt.isRegistered<ErrorReporter>()) {
        DIManager.errorReporter.recordError(error, stackTrace, fatal: true);
      }
    },
  );
}

void _registerGlobalErrorHandlers() {
  final reporter = DIManager.errorReporter;
  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    reporter.recordError(details.exception, details.stack, fatal: true);
  };
  PlatformDispatcher.instance.onError = (error, stackTrace) {
    reporter.recordError(error, stackTrace, fatal: true);
    return true;
  };
}
