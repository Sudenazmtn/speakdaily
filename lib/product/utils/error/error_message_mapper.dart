import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_ai/firebase_ai.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/utils/error/auth_exception.dart';
import 'package:speakdaily/product/utils/error/conversation_exception.dart';

abstract final class ErrorMessageMapper {
  static String fromException(Object error) => _keyOf(error).tr();

  static String _keyOf(Object error) => switch (error) {
    final ConversationException e => _fromConversation(e.error),
    final AuthException e => _fromAuthError(e.error),
    QuotaExceeded() => LocaleKeys.errors_quotaExceeded,
    InvalidApiKey() ||
    ServiceApiNotEnabled() ||
    UnsupportedUserLocation() => LocaleKeys.errors_aiNotConfigured,
    FirebaseAIException() ||
    FirebaseAISdkException() => LocaleKeys.errors_aiUnavailable,
    final FirebaseAuthException e => _fromAuth(e.code),
    final FirebaseException e => _fromFirebase(e.code),
    TimeoutException() => LocaleKeys.errors_timeout,
    FormatException() => LocaleKeys.errors_aiUnavailable,
    _ => LocaleKeys.errors_unknown,
  };

  static String _fromConversation(ConversationError error) => switch (error) {
    ConversationError.scenarioNotFound => LocaleKeys.errors_notFound,
    ConversationError.noActiveScenario => LocaleKeys.errors_unknown,
    ConversationError.invalidInput => LocaleKeys.errors_invalidInput,
    ConversationError.emptyReply => LocaleKeys.errors_emptyReply,
    ConversationError.speechUnavailable => LocaleKeys.errors_speechUnavailable,
    ConversationError.microphoneUnavailable =>
      LocaleKeys.errors_microphoneUnavailable,
  };

  static String _fromAuthError(AuthError error) => switch (error) {
    AuthError.cancelled => LocaleKeys.errors_unknown,
    AuthError.invalidCredentials => LocaleKeys.errors_wrongCredentials,
    AuthError.emailInUse => LocaleKeys.errors_emailInUse,
    AuthError.accountExists => LocaleKeys.errors_accountExists,
    AuthError.notSignedIn => LocaleKeys.errors_unauthorized,
  };

  static String _fromAuth(String code) => switch (code) {
    'network-request-failed' => LocaleKeys.errors_network,
    'too-many-requests' => LocaleKeys.errors_quotaExceeded,
    'invalid-credential' ||
    'invalid-login-credentials' ||
    'wrong-password' ||
    'user-not-found' => LocaleKeys.errors_wrongCredentials,
    'email-already-in-use' => LocaleKeys.errors_emailInUse,
    'credential-already-in-use' || 'account-exists-with-different-credential' =>
      LocaleKeys.errors_accountExists,
    'weak-password' => LocaleKeys.errors_weakPassword,
    'invalid-email' => LocaleKeys.errors_invalidEmail,
    'user-disabled' => LocaleKeys.errors_userDisabled,
    'operation-not-allowed' ||
    'admin-restricted-operation' => LocaleKeys.errors_providerDisabled,
    _ => LocaleKeys.errors_unknown,
  };

  static String _fromFirebase(String code) => switch (code) {
    'permission-denied' => LocaleKeys.errors_permissionDenied,
    'not-found' => LocaleKeys.errors_notFound,
    'unauthenticated' => LocaleKeys.errors_unauthorized,
    'deadline-exceeded' => LocaleKeys.errors_timeout,
    'resource-exhausted' => LocaleKeys.errors_quotaExceeded,
    'unavailable' || 'network-error' => LocaleKeys.errors_network,
    'invalid-argument' ||
    'failed-precondition' => LocaleKeys.errors_invalidInput,
    _ => LocaleKeys.errors_unknown,
  };
}
