import 'dart:developer' as developer;

import 'package:speakdaily/product/utils/error/error_reporter.dart';

final class ConsoleErrorReporter implements ErrorReporter {
  const new();

  static const _name = 'ErrorReporter';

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
      reason ?? 'Recorded error',
      name: _name,
      error: error,
      stackTrace: stackTrace,
    );
  }

  @override
  void log(String message) => developer.log(message, name: _name);

  @override
  void setUserId(String? userId) {}
}
