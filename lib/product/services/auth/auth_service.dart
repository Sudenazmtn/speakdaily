import 'package:speakdaily/product/models/app_user_model.dart';

abstract interface class AuthService {
  Stream<AppUserModel?> authStateChanges();

  AppUserModel? get currentUser;

  String get requireUserId;

  Future<void> continueAsGuest();

  Future<void> signInWithEmail({
    required String email,
    required String password,
  });

  Future<void> registerWithEmail({
    required String displayName,
    required String email,
    required String password,
  });

  Future<void> continueWithGoogle();

  Future<void> sendPasswordReset(String email);

  Future<void> signOut();
}
