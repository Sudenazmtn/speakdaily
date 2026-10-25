enum AuthStatus {
  unknown,
  signedOut,
  guest,
  member;

  bool get isSignedIn => this == AuthStatus.guest || this == AuthStatus.member;
  bool get isGuest => this == AuthStatus.guest;
  bool get isMember => this == AuthStatus.member;
}
