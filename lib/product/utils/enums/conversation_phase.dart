enum ConversationPhase {
  idle,
  listening,
  thinking,
  speaking;

  bool get isIdle => this == ConversationPhase.idle;
  bool get isListening => this == ConversationPhase.listening;
  bool get isThinking => this == ConversationPhase.thinking;
  bool get isSpeaking => this == ConversationPhase.speaking;
}
