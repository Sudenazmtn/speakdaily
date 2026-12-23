import 'dart:developer' as developer;

import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:speakdaily/firebase_options.dart';
import 'package:speakdaily/product/init/config/app_environment.dart';
import 'package:speakdaily/product/utils/constants/app_log_tags.dart';
import 'package:speakdaily/product/utils/enums/demo_reason.dart';

abstract final class FirebaseInitializer {
  static Future<DemoReason?> initialize() async {
    try {
      if (Firebase.apps.isEmpty) {
        await Firebase.initializeApp(
          options: DefaultFirebaseOptions.currentPlatform,
        );
      }
    } on Object catch (e, st) {
      _log(AppLogTags.firebaseNotConfigured, e, st);
      return DemoReason.firebaseNotConfigured;
    }
    return await _activateAppCheck();
  }

  static void _log(String message, Object error, StackTrace stackTrace) =>
      developer.log(
        message,
        name: AppLogTags.firebaseInitializer,
        error: error,
        stackTrace: stackTrace,
      );

  static Future<DemoReason?> _activateAppCheck() async {
    if (kIsWeb && !kDebugMode && AppEnvironment.recaptchaSiteKey.isEmpty) {
      return DemoReason.webAppCheckKeyMissing;
    }
    try {
      await FirebaseAppCheck.instance.activate(
        providerWeb: _webProvider,
        providerAndroid: kDebugMode
            ? AndroidDebugProvider(debugToken: AppEnvironment.debugTokenOrNull)
            : const AndroidPlayIntegrityProvider(),
        providerApple: kDebugMode
            ? AppleDebugProvider(debugToken: AppEnvironment.debugTokenOrNull)
            : const AppleAppAttestWithDeviceCheckFallbackProvider(),
      );
      return null;
    } on Object catch (e, st) {
      _log(AppLogTags.appCheckFailed, e, st);
      return DemoReason.appCheckFailed;
    }
  }

  static WebProvider? get _webProvider {
    if (!kIsWeb) return null;
    if (kDebugMode) {
      return WebDebugProvider(debugToken: AppEnvironment.debugTokenOrNull);
    }
    return ReCaptchaEnterpriseProvider(AppEnvironment.recaptchaSiteKey);
  }
}
