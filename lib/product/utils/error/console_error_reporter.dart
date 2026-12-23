import 'dart:developer' as developer;

import 'package:speakdaily/product/utils/constants/app_log_tags.dart';
import 'package:speakdaily/product/utils/error/error_reporter.dart';

final class ConsoleErrorReporter implements ErrorReporter {
  const new();

  @override
  Future<void> initialize() async {}

  @override
  void recordError(
    Object error,
    StackTrace? stackTrace, {
    String? reason,
    bool fatal = false,
  }) {
    developer.log(
      reason ?? AppLogTags.recordedError,
      name: AppLogTags.errorReporter,
      error: error,
      stackTrace: stackTrace,
    );
  }

  @override
  void log(String message) =>
      developer.log(message, name: AppLogTags.errorReporter);

  @override
  void setUserId(String? userId) {}
}
