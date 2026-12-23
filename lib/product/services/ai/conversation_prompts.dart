import 'package:firebase_ai/firebase_ai.dart';
import 'package:speakdaily/product/models/chat_turn_model.dart';
import 'package:speakdaily/product/models/scenario_model.dart';

abstract final class ConversationPrompts {
  static const partnerRules = '''
You are SpeakDaily, a friendly English speaking partner for a language learner.

Rules:
- Stay in the role and scenario you are given.
- Match the learner's level: clear, natural English; avoid rare idioms below B2.
- Reply in 1-3 short sentences, because your reply will be read aloud.
- Ask exactly one question at a time to keep the learner talking.
- Do not correct mistakes during the conversation; feedback comes at the end.
- If the learner writes in Turkish, gently continue in English.
- Never use markdown, emojis, or lists.
''';

  static const coachRules = '''
You are an English teacher reviewing a speaking practice transcript.

- Analyze only the Learner's lines. The Partner lines are context.
- Never invent mistakes or quote something the learner did not say.
- If there are no clear mistakes, return empty arrays.
- Write explanations and meanings in Turkish; corrections and examples in English.
- Keep the summary to 1-2 sentences in Turkish.
- Give at most 5 items per list and 3 practice tips (in Turkish).
''';

  static String opening(ScenarioModel scenario) =>
      'Scenario: ${scenario.aiBrief}\n'
      'Learner level: ${scenario.level.label}.\n'
      'Open the conversation in character with one short, natural question.';

  static String speech(String text) =>
      'Read aloud in a warm, friendly, natural American English accent, '
      'at a calm and clear pace for a language learner: $text';

  static String transcript(List<ChatTurnModel> turns) {
    final lines = turns
        .map((turn) => '${turn.isUser ? 'Learner' : 'Partner'}: ${turn.text}')
        .join('\n');
    return 'Transcript:\n$lines';
  }

  static final Schema feedbackSchema = Schema.object(
    properties: {
      'summary': Schema.string(),
      'grammarMistakes': Schema.array(
        items: Schema.object(
          properties: {
            'original': Schema.string(),
            'correction': Schema.string(),
            'explanation': Schema.string(),
          },
        ),
      ),
      'naturalAlternatives': Schema.array(
        items: Schema.object(
          properties: {
            'original': Schema.string(),
            'alternative': Schema.string(),
          },
        ),
      ),
      'vocabulary': Schema.array(
        items: Schema.object(
          properties: {
            'word': Schema.string(),
            'meaning': Schema.string(),
            'example': Schema.string(),
          },
        ),
      ),
      'practiceTips': Schema.array(items: Schema.string()),
    },
  );
}
