import 'package:speakdaily/product/init/di/di_manager.dart';
import 'package:speakdaily/product/models/chat_turn_model.dart';
import 'package:speakdaily/product/models/scenario_model.dart';
import 'package:speakdaily/product/models/session_feedback_model.dart';
import 'package:speakdaily/product/utils/constants/app_log_tags.dart';

final class ConversationRecorder {
  String? _sessionId;
  DateTime _startedAt = DateTime.now();

  void open(ScenarioModel scenario) {
    _startedAt = DateTime.now();
    try {
      final sessionId = DIManager.sessionService.newSessionId();
      _sessionId = sessionId;
      _bestEffort(
        () => DIManager.sessionService.createSession(sessionId, scenario),
      );
    } on Object catch (e, st) {
      DIManager.errorReporter.recordError(
        e,
        st,
        reason: AppLogTags.recorderOpen,
      );
    }
  }

  void addTurn(ChatTurnModel turn) {
    final sessionId = _sessionId;
    if (sessionId == null) return;
    _bestEffort(() => DIManager.sessionService.addTurn(sessionId, turn));
  }

  Future<void> complete(SessionFeedbackModel feedback) async {
    final duration = DateTime.now().difference(_startedAt);
    final sessionId = _sessionId;
    if (sessionId != null) {
      await DIManager.sessionService.completeSession(
        sessionId,
        feedback: feedback,
        duration: duration,
      );
    }
    await DIManager.progressService.recordPractice(duration);
  }

  void _bestEffort(Future<void> Function() write) {
    Future<void> run() async {
      try {
        await write();
      } on Object catch (e, st) {
        DIManager.errorReporter.recordError(
          e,
          st,
          reason: AppLogTags.recorderWrite,
        );
      }
    }

    run().ignore();
  }
}
