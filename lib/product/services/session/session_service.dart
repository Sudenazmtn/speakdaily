import 'package:speakdaily/product/models/chat_turn_model.dart';
import 'package:speakdaily/product/models/scenario_model.dart';
import 'package:speakdaily/product/models/session_feedback_model.dart';
import 'package:speakdaily/product/models/session_record_model.dart';

abstract interface class SessionService {
  String newSessionId();

  Future<void> createSession(String sessionId, ScenarioModel scenario);

  Future<void> addTurn(String sessionId, ChatTurnModel turn);

  Future<void> completeSession(
    String sessionId, {
    required SessionFeedbackModel feedback,
    required Duration duration,
  });

  Future<List<SessionRecordModel>> getCompletedSessions();
}
