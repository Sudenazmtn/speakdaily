import 'package:firebase_ai/firebase_ai.dart';
import 'package:speakdaily/product/utils/constants/app_log_tags.dart';
import 'package:speakdaily/product/utils/error/error_reporter.dart';

typedef ModelRequest<T> = Future<T> Function();

final class ModelFallback {
  new(this._reporter);

  final ErrorReporter _reporter;
  bool _preferBackup = false;

  Future<T> run<T>({
    required ModelRequest<T> primary,
    required ModelRequest<T>? backup,
    required Duration timeout,
  }) async {
    if (backup == null) return await primary().timeout(timeout);
    final (first, second) = _preferBackup
        ? (backup, primary)
        : (primary, backup);
    try {
      return await first().timeout(timeout);
    } on Object catch (e, st) {
      if (_isConfigurationError(e)) rethrow;
      _reporter.recordError(e, st, reason: AppLogTags.aiModelFallback);
    }
    final result = await second().timeout(timeout);
    _preferBackup = !_preferBackup;
    return result;
  }

  static bool _isConfigurationError(Object error) =>
      error is InvalidApiKey ||
      error is ServiceApiNotEnabled ||
      error is UnsupportedUserLocation;
}
