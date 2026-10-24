abstract final class AppEnvironment {
  static const recaptchaSiteKey = String.fromEnvironment('RECAPTCHA_SITE_KEY');

  static const appCheckDebugToken = String.fromEnvironment(
    'APP_CHECK_DEBUG_TOKEN',
  );

  static String? get debugTokenOrNull =>
      appCheckDebugToken.isEmpty ? null : appCheckDebugToken;
}
