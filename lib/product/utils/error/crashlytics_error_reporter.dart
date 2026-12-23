import 'dart:async';
import 'dart:developer' as developer;

import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:speakdaily/product/utils/constants/app_log_tags.dart';
import 'package:speakdaily/product/utils/error/error_reporter.dart';

final class CrashlyticsErrorReporter implements ErrorReporter {
  new() : _crashlytics = FirebaseCrashlytics.instance;

  final FirebaseCrashlytics _crashlytics;

  @override
  Future<void> initialize() =>
      _crashlytics.setCrashlyticsCollectionEnabled(!kDebugMode);

  @override
  void recordError(
    Object error,
    StackTrace? stackTrace, {
    String? reason,
    bool fatal = false,
  }) {
    if (kDebugMode) {
      developer.log(
        reason ?? AppLogTags.recordedError,
        name: AppLogTags.errorReporter,
        error: error,
        stackTrace: stackTrace,
      );
    }
    unawaited(
      _crashlytics.recordError(
        error,
        stackTrace,
        reason: reason,
        fatal: fatal,
      ),
    );
  }

  @override
  void log(String message) => unawaited(_crashlytics.log(message));

  @override
  void setUserId(String? userId) =>
      unawaited(_crashlytics.setUserIdentifier(userId ?? ''));
}
