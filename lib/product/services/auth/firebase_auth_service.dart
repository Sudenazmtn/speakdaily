import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:speakdaily/product/models/app_user_model.dart';
import 'package:speakdaily/product/services/auth/auth_service.dart';
import 'package:speakdaily/product/utils/error/auth_exception.dart';

final class FirebaseAuthService implements AuthService {
  new() : _auth = FirebaseAuth.instance;

  final FirebaseAuth _auth;
  Future<void>? _googleInitialization;

  static const _credentialInUse = 'credential-already-in-use';
  static const _popupClosedCodes = {
    'popup-closed-by-user',
    'cancelled-popup-request',
  };

  @override
  Stream<AppUserModel?> authStateChanges() => _auth.userChanges().map(_toModel);

  @override
  AppUserModel? get currentUser => _toModel(_auth.currentUser);

  @override
  String get requireUserId {
    final user = _auth.currentUser;
    if (user == null) throw const AuthException(AuthError.notSignedIn);
    return user.uid;
  }

  @override
  Future<void> continueAsGuest() async {
    if (_auth.currentUser != null) return;
    await _auth.signInAnonymously();
  }

  @override
  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  @override
  Future<void> registerWithEmail({
    required String displayName,
    required String email,
    required String password,
  }) async {
    final credential = EmailAuthProvider.credential(
      email: email.trim(),
      password: password,
    );
    final guest = _auth.currentUser;
    final result = guest != null && guest.isAnonymous
        ? await guest.linkWithCredential(credential)
        : await _auth.createUserWithEmailAndPassword(
            email: email.trim(),
            password: password,
          );
    final user = result.user;
    if (user == null) return;
    await user.updateDisplayName(displayName.trim());
    await user.sendEmailVerification();
    await user.reload();
  }

  @override
  Future<void> continueWithGoogle() async {
    try {
      final guest = _auth.currentUser;
      final linkGuest = guest != null && guest.isAnonymous;
      if (kIsWeb) {
        final provider = GoogleAuthProvider();
        linkGuest
            ? await guest.linkWithPopup(provider)
            : await _auth.signInWithPopup(provider);
        return;
      }
      final credential = await _googleCredential();
      linkGuest
          ? await guest.linkWithCredential(credential)
          : await _auth.signInWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      if (_popupClosedCodes.contains(e.code)) {
        throw const AuthException(AuthError.cancelled);
      }
      final existing = e.credential;
      if (e.code == _credentialInUse && existing != null) {
        await _auth.signInWithCredential(existing);
        return;
      }
      rethrow;
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        throw const AuthException(AuthError.cancelled);
      }
      rethrow;
    }
  }

  Future<AuthCredential> _googleCredential() async {
    await (_googleInitialization ??= GoogleSignIn.instance.initialize(
      clientId: defaultTargetPlatform == TargetPlatform.iOS
          ? _auth.app.options.iosClientId
          : null,
    ));
    final account = await GoogleSignIn.instance.authenticate();
    return GoogleAuthProvider.credential(
      idToken: account.authentication.idToken,
    );
  }

  @override
  Future<void> sendPasswordReset(String email) =>
      _auth.sendPasswordResetEmail(email: email.trim());

  @override
  Future<void> signOut() async {
    if (!kIsWeb && _googleInitialization != null) {
      await GoogleSignIn.instance.signOut();
    }
    await _auth.signOut();
  }

  static AppUserModel? _toModel(User? user) => user == null
      ? null
      : AppUserModel(
          uid: user.uid,
          isGuest: user.isAnonymous,
          email: user.email,
          displayName: user.displayName,
        );
}
