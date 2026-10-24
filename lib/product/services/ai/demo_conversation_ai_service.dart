import 'package:speakdaily/product/models/chat_turn_model.dart';
import 'package:speakdaily/product/models/grammar_mistake_model.dart';
import 'package:speakdaily/product/models/natural_alternative_model.dart';
import 'package:speakdaily/product/models/scenario_model.dart';
import 'package:speakdaily/product/models/session_feedback_model.dart';
import 'package:speakdaily/product/models/vocabulary_item_model.dart';
import 'package:speakdaily/product/services/ai/conversation_ai_service.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';

final class DemoConversationAiService implements ConversationAiService {
  static const _openers = {
    'cafe': 'Hi there! Welcome in. What can I get started for you today?',
    'interview':
        'Thanks for coming in today. Could you tell me a little about '
        'yourself?',
    'small_talk': "Hey, I don't think we've met! How do you know the host?",
    'travel': 'Good morning! May I see your passport and booking, please?',
  };

  static const _fallbackOpener = 'Hi! What would you like to talk about?';

  static const _followUps = [
    'That sounds great. Could you tell me a bit more about that?',
    'Interesting! Why did you choose that?',
    'Nice. And how do you usually spend your weekends?',
    'I see. What would you like to do next?',
  ];

  static const _sampleFeedback = SessionFeedbackModel(
    summary:
        'Demo modu: Firebase bağlandığında gerçek analiz burada görünecek.',
    grammarMistakes: [
      GrammarMistakeModel(
        original: 'I want a coffee',
        correction: "I'd like a coffee, please.",
        explanation: "Sipariş verirken 'I'd like' daha kibar ve doğaldır.",
      ),
    ],
    naturalAlternatives: [
      NaturalAlternativeModel(
        original: 'Very good',
        alternative: 'That sounds great!',
      ),
    ],
    vocabulary: [
      VocabularyItemModel(
        word: 'to go',
        meaning: 'paket (götürmek üzere)',
        example: 'Can I get a latte to go?',
      ),
    ],
    practiceTips: ["Kibar istek kalıplarını tekrar et: Could I…, I'd like…"],
  );

  int _turnIndex = 0;

  @override
  Future<String> startScenario(ScenarioModel scenario) async {
    _turnIndex = 0;
    await Future<void>.delayed(AppDurations.demoReplyLatency);
    return _openers[scenario.id] ?? _fallbackOpener;
  }

  @override
  Future<String> sendTurn(String userText) async {
    await Future<void>.delayed(AppDurations.demoReplyLatency);
    return _followUps[_turnIndex++ % _followUps.length];
  }

  @override
  Future<SessionFeedbackModel> generateFeedback(
    List<ChatTurnModel> turns,
  ) async {
    await Future<void>.delayed(AppDurations.demoReplyLatency);
    return _sampleFeedback;
  }
}
