import 'package:easy_localization/easy_localization.dart';
import 'package:speakdaily/product/init/data/scenario_ids.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/models/grammar_mistake_model.dart';
import 'package:speakdaily/product/models/natural_alternative_model.dart';
import 'package:speakdaily/product/models/session_feedback_model.dart';
import 'package:speakdaily/product/models/vocabulary_item_model.dart';

abstract final class DemoContent {
  static const googleEmail = 'demo.google@speakdaily.app';
  static const googleName = 'Demo Google';
  static const userIdPrefix = 'local_user_';
  static const sessionIdPrefix = 'local_';

  static const _defaultOpener = 'Hi! What would you like to talk about?';
  static const Map<String, String> _openers = {
    ScenarioIds.cafe:
        'Hi there! Welcome in. What can I get started for you today?',
    ScenarioIds.interview:
        'Thanks for coming in today. Could you tell me a little about '
        'yourself?',
    ScenarioIds.smallTalk:
        "Hey, I don't think we've met! How do you know the host?",
    ScenarioIds.travel:
        'Good morning! May I see your passport and booking, please?',
  };

  static const List<String> _followUps = [
    'That sounds great. Could you tell me a bit more about that?',
    'Interesting! Why did you choose that?',
    'Nice. And how do you usually spend your weekends?',
    'I see. What would you like to do next?',
  ];

  static String openerFor(String scenarioId) =>
      _openers[scenarioId] ?? _defaultOpener;

  static String followUpAt(int turn) => _followUps[turn % _followUps.length];

  static SessionFeedbackModel get feedback => SessionFeedbackModel(
    summary: LocaleKeys.demo_reportSummary.tr(),
    grammarMistakes: [
      GrammarMistakeModel(
        original: 'I want a coffee',
        correction: "I'd like a coffee, please.",
        explanation: LocaleKeys.demo_grammarExplanation.tr(),
      ),
    ],
    naturalAlternatives: const [
      NaturalAlternativeModel(
        original: 'Very good',
        alternative: 'That sounds great!',
      ),
    ],
    vocabulary: [
      VocabularyItemModel(
        word: 'to go',
        meaning: LocaleKeys.demo_wordMeaning.tr(),
        example: 'Can I get a latte to go?',
      ),
    ],
    practiceTips: [LocaleKeys.demo_practiceTip.tr()],
  );
}
