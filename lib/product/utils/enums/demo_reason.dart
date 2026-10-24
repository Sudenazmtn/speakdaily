import 'package:speakdaily/product/init/localization/locale_keys.g.dart';

enum DemoReason {
  firebaseNotConfigured(LocaleKeys.demo_firebaseNotConfigured),
  webAppCheckKeyMissing(LocaleKeys.demo_webAppCheckKeyMissing),
  appCheckFailed(LocaleKeys.demo_appCheckFailed);

  new(this.messageKey);

  final String messageKey;
}
