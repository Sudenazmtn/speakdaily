import 'dart:async';

import 'package:speakdaily/product/models/app_user_model.dart';
import 'package:speakdaily/product/services/auth/auth_service.dart';
import 'package:speakdaily/product/utils/error/auth_exception.dart';

final class LocalAuthService implements AuthService {
  final StreamController<AppUserModel?> _changes =
      StreamController<AppUserModel?>.broadcast();
  final Map<String, ({String password, AppUserModel user})> _accounts = {};
  AppUserModel? _current;
  int _counter = 0;

  static const _demoGoogleEmail = 'demo.google@speakdaily.app';
  static const _demoGoogleName = 'Demo Google';

  @override
  Stream<AppUserModel?> authStateChanges() => Stream.multi((controller) {
    controller.add(_current);
    final subscription = _changes.stream.listen(
      controller.add,
      onError: controller.addError,
      onDone: controller.close,
    );
    controller.onCancel = subscription.cancel;
  });

  @override
  AppUserModel? get currentUser => _current;

  @override
  String get requireUserId {
    final user = _current;
    if (user == null) throw const AuthException(AuthError.notSignedIn);
    return user.uid;
  }

  @override
  Future<void> continueAsGuest() async {
    _set(_current ?? AppUserModel(uid: _nextUid(), isGuest: true));
  }

  @override
  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    final account = _accounts[email.trim().toLowerCase()];
    if (account == null || account.password != password) {
      throw const AuthException(AuthError.invalidCredentials);
    }
    _set(account.user);
  }

  @override
  Future<void> registerWithEmail({
    required String displayName,
    required String email,
    required String password,
  }) async {
    final key = email.trim().toLowerCase();
    if (_accounts.containsKey(key)) {
      throw const AuthException(AuthError.emailInUse);
    }
    final guest = _current;
    final user = AppUserModel(
      uid: guest != null && guest.isGuest ? guest.uid : _nextUid(),
      isGuest: false,
      email: email.trim(),
      displayName: displayName.trim(),
    );
    _accounts[key] = (password: password, user: user);
    _set(user);
  }

  @override
  Future<void> continueWithGoogle() async {
    final guest = _current;
    final existing = _accounts[_demoGoogleEmail];
    final user =
        existing?.user ??
        AppUserModel(
          uid: guest != null && guest.isGuest ? guest.uid : _nextUid(),
          isGuest: false,
          email: _demoGoogleEmail,
          displayName: _demoGoogleName,
        );
    _accounts[_demoGoogleEmail] = (password: '', user: user);
    _set(user);
  }

  @override
  Future<void> sendPasswordReset(String email) async {}

  @override
  Future<void> signOut() async => _set(null);

  void _set(AppUserModel? user) {
    _current = user;
    _changes.add(user);
  }

  String _nextUid() => 'local_user_${_counter++}';
}
