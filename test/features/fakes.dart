import 'package:flutter/foundation.dart';
import 'package:speakdaily/product/models/chat_turn_model.dart';
import 'package:speakdaily/product/models/progress_model.dart';
import 'package:speakdaily/product/models/scenario_model.dart';
import 'package:speakdaily/product/models/session_feedback_model.dart';
import 'package:speakdaily/product/models/session_record_model.dart';
import 'package:speakdaily/product/services/ai/conversation_ai_service.dart';
import 'package:speakdaily/product/services/progress/progress_service.dart';
import 'package:speakdaily/product/services/session/session_service.dart';
import 'package:speakdaily/product/services/speech/speech_service.dart';
import 'package:speakdaily/product/utils/error/conversation_exception.dart';

final class FakeConversationAi implements ConversationAiService {
  new({this.startError});

  final Exception? startError;
  Exception? sendTurnError;
  final List<String> sentTurns = [];

  static const opener = 'Hi! What can I get you?';
  static const reply = 'Great choice. Anything else?';
  static const feedback = SessionFeedbackModel(summary: 'Nice work');

  @override
  Future<String> startScenario(ScenarioModel scenario) async {
    final error = startError;
    if (error != null) throw error;
    return opener;
  }

  @override
  Future<String> sendTurn(String userText) async {
    sentTurns.add(userText);
    final error = sendTurnError;
    if (error != null) throw error;
    return reply;
  }

  @override
  Future<SessionFeedbackModel> generateFeedback(
    List<ChatTurnModel> turns,
  ) async => feedback;
}

final class FakeSpeechService implements SpeechService {
  new({this.available = true});

  bool available;
  final ValueNotifier<double> _level = ValueNotifier(0);
  final List<String> spoken = [];
  SpeechResultCallback? _onResult;
  VoidCallback? _onDone;
  ValueChanged<ConversationError>? _onError;
  int stopAllCount = 0;

  @override
  ValueListenable<double> get soundLevel => _level;

  @override
  Future<bool> initialize() async => available;

  @override
  Future<void> listen({
    required SpeechResultCallback onResult,
    required VoidCallback onDone,
    required ValueChanged<ConversationError> onError,
  }) async {
    if (!available) {
      throw const ConversationException(ConversationError.speechUnavailable);
    }
    _onResult = onResult;
    _onDone = onDone;
    _onError = onError;
  }

  void emitResult(String text, {required bool isFinal}) =>
      _onResult?.call(text, isFinal: isFinal);

  void emitDone() => _onDone?.call();

  void emitError(ConversationError error) => _onError?.call(error);

  @override
  Future<void> stopListening() async {}

  @override
  Future<void> speak(String text) async => spoken.add(text);

  @override
  Future<void> stopSpeaking() async {}

  @override
  Future<void> stopAll() async {
    stopAllCount++;
    _onResult = null;
    _onDone = null;
  }
}

final class CountingProgressService implements ProgressService {
  int loadCount = 0;

  @override
  Future<ProgressModel> getProgress() async {
    loadCount++;
    return const ProgressModel();
  }

  @override
  Future<void> recordPractice(Duration practice) async {}
}

final class FakeSessionHistory implements SessionService {
  new({this.error});

  Exception? error;

  @override
  String newSessionId() => 'fake';

  @override
  Future<void> createSession(String sessionId, ScenarioModel scenario) async {}

  @override
  Future<void> addTurn(String sessionId, ChatTurnModel turn) async {}

  @override
  Future<void> completeSession(
    String sessionId, {
    required SessionFeedbackModel feedback,
    required Duration duration,
  }) async {}

  @override
  Future<List<SessionRecordModel>> getCompletedSessions() async {
    final error = this.error;
    if (error != null) throw error;
    return const [];
  }
}
