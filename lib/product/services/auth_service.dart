import 'package:firebase_auth/firebase_auth.dart';

final class AuthService {
  new() : _auth = FirebaseAuth.instance;

  final FirebaseAuth _auth;

  static const _unauthenticated = 'unauthenticated';

  Future<String> ensureSignedIn() async {
    final user = _auth.currentUser ?? (await _auth.signInAnonymously()).user;
    if (user == null) throw FirebaseAuthException(code: _unauthenticated);
    return user.uid;
  }

  String get requireUserId {
    final user = _auth.currentUser;
    if (user == null) throw FirebaseAuthException(code: _unauthenticated);
    return user.uid;
  }
}
