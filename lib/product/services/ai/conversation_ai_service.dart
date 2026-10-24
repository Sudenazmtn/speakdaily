import 'package:speakdaily/product/models/chat_turn_model.dart';
import 'package:speakdaily/product/models/scenario_model.dart';
import 'package:speakdaily/product/models/session_feedback_model.dart';

abstract interface class ConversationAiService {
  Future<String> startScenario(ScenarioModel scenario);

  Future<String> sendTurn(String userText);

  Future<SessionFeedbackModel> generateFeedback(List<ChatTurnModel> turns);
}
