import 'package:speakdaily/product/init/data/demo_content.dart';
import 'package:speakdaily/product/models/chat_turn_model.dart';
import 'package:speakdaily/product/models/scenario_model.dart';
import 'package:speakdaily/product/models/session_feedback_model.dart';
import 'package:speakdaily/product/services/session/session_service.dart';

final class LocalSessionService implements SessionService {
  final Map<String, List<ChatTurnModel>> _turns = {};
  final Map<String, SessionFeedbackModel> _feedback = {};
  int _counter = 0;

  @override
  String newSessionId() => '${DemoContent.sessionIdPrefix}${_counter++}';

  @override
  Future<void> createSession(String sessionId, ScenarioModel scenario) async {
    _turns[sessionId] = [];
  }

  @override
  Future<void> addTurn(String sessionId, ChatTurnModel turn) async {
    (_turns[sessionId] ??= []).add(turn);
  }

  @override
  Future<void> completeSession(
    String sessionId, {
    required SessionFeedbackModel feedback,
    required Duration duration,
  }) async {
    _feedback[sessionId] = feedback;
  }

  List<ChatTurnModel> turnsOf(String sessionId) =>
      List.unmodifiable(_turns[sessionId] ?? const []);

  SessionFeedbackModel? feedbackOf(String sessionId) => _feedback[sessionId];
}
