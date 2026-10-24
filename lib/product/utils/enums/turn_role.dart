enum TurnRole {
  user,
  assistant;

  bool get isUser => this == TurnRole.user;
}
