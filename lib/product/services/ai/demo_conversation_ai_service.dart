import 'package:speakdaily/product/init/data/demo_content.dart';
import 'package:speakdaily/product/models/chat_turn_model.dart';
import 'package:speakdaily/product/models/scenario_model.dart';
import 'package:speakdaily/product/models/session_feedback_model.dart';
import 'package:speakdaily/product/services/ai/conversation_ai_service.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';

final class DemoConversationAiService implements ConversationAiService {
  int _turnIndex = 0;

  @override
  Future<String> startScenario(ScenarioModel scenario) async {
    _turnIndex = 0;
    await Future<void>.delayed(AppDurations.demoReplyLatency);
    return DemoContent.openerFor(scenario.id);
  }

  @override
  Future<String> sendTurn(String userText) async {
    await Future<void>.delayed(AppDurations.demoReplyLatency);
    return DemoContent.followUpAt(_turnIndex++);
  }

  @override
  Future<SessionFeedbackModel> generateFeedback(
    List<ChatTurnModel> turns,
  ) async {
    await Future<void>.delayed(AppDurations.demoReplyLatency);
    return DemoContent.feedback;
  }
}
