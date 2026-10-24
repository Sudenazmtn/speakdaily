import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

enum AppLocales {
  tr(Locale('tr')),
  en(Locale('en'));

  new(this.locale);

  final Locale locale;
}

final class LocalizationManager extends StatelessWidget {
  const new({required this.child, super.key});

  static const _localePath = 'assets/locales';

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return EasyLocalization(
      path: _localePath,
      useOnlyLangCode: true,
      fallbackLocale: AppLocales.tr.locale,
      supportedLocales: [for (final locale in AppLocales.values) locale.locale],
      child: child,
    );
  }
}
