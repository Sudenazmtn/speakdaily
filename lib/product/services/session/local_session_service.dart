import 'package:speakdaily/product/init/data/demo_content.dart';
import 'package:speakdaily/product/models/chat_turn_model.dart';
import 'package:speakdaily/product/models/scenario_model.dart';
import 'package:speakdaily/product/models/session_feedback_model.dart';
import 'package:speakdaily/product/models/session_record_model.dart';
import 'package:speakdaily/product/services/session/session_service.dart';
import 'package:speakdaily/product/utils/constants/app_constants.dart';

final class LocalSessionService implements SessionService {
  final Map<String, List<ChatTurnModel>> _turns = {};
  final Map<String, SessionRecordModel> _records = {};
  int _counter = 0;

  @override
  String newSessionId() => '${DemoContent.sessionIdPrefix}${_counter++}';

  @override
  Future<void> createSession(String sessionId, ScenarioModel scenario) async {
    _turns[sessionId] = [];
    _records[sessionId] = SessionRecordModel(
      id: sessionId,
      scenarioId: scenario.id,
      level: scenario.level.label,
    );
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
    _records.update(
      sessionId,
      (record) => record.copyWith(
        turnCount: turnsOf(sessionId).where((turn) => turn.isUser).length,
        durationSeconds: duration.inSeconds,
        feedback: feedback,
        completedAt: DateTime.now(),
      ),
    );
  }

  @override
  Future<List<SessionRecordModel>> getCompletedSessions() async => _records
      .values
      .where((record) => record.completedAt != null)
      .toList()
      .reversed
      .take(AppConstants.maxHistorySessions)
      .toList();

  List<ChatTurnModel> turnsOf(String sessionId) =>
      List.unmodifiable(_turns[sessionId] ?? const []);
}
