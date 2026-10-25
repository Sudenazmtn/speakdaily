enum AuthError {
  cancelled,
  invalidCredentials,
  emailInUse,
  accountExists,
  notSignedIn,
}

final class AuthException implements Exception {
  const new(this.error);

  final AuthError error;

  bool get isCancelled => error == AuthError.cancelled;

  @override
  String toString() => 'AuthException(${error.name})';
}
