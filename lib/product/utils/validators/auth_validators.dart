import 'package:easy_localization/easy_localization.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/utils/constants/app_constants.dart';
import 'package:speakdaily/product/utils/constants/app_patterns.dart';

abstract final class AuthValidators {
  static String? email(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return LocaleKeys.validation_emailRequired.tr();
    if (!AppPatterns.email.hasMatch(text)) {
      return LocaleKeys.validation_emailInvalid.tr();
    }
    return null;
  }

  static String? password(String? value) {
    final text = value ?? '';
    if (text.isEmpty) return LocaleKeys.validation_passwordRequired.tr();
    if (text.length < AppConstants.minPasswordLength) {
      return LocaleKeys.validation_passwordTooShort.tr(
        args: ['${AppConstants.minPasswordLength}'],
      );
    }
    return null;
  }

  static String? loginPassword(String? value) => (value ?? '').isEmpty
      ? LocaleKeys.validation_passwordRequired.tr()
      : null;

  static String? Function(String?) confirmPassword(
    String Function() original,
  ) =>
      (value) => value == original()
      ? null
      : LocaleKeys.validation_passwordMismatch.tr();

  static String? displayName(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return LocaleKeys.validation_nameRequired.tr();
    if (text.length > AppConstants.maxDisplayNameLength) {
      return LocaleKeys.validation_nameTooLong.tr(
        args: ['${AppConstants.maxDisplayNameLength}'],
      );
    }
    return null;
  }
}
