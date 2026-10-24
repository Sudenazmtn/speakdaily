abstract interface class ErrorReporter {
  Future<void> initialize();

  void recordError(
    Object error,
    StackTrace? stackTrace, {
    String? reason,
    bool fatal = false,
  });

  void log(String message);

  void setUserId(String? userId);
}
