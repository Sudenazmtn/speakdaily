enum ConversationError {
  scenarioNotFound,
  noActiveScenario,
  invalidInput,
  emptyReply,
  speechUnavailable,
  microphoneUnavailable,
}

final class ConversationException implements Exception {
  const new(this.error);

  final ConversationError error;

  @override
  String toString() => 'ConversationException(${error.name})';
}
