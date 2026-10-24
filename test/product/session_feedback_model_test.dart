import 'package:firebase_ai/firebase_ai.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:speakdaily/product/models/model_settings_model.dart';
import 'package:speakdaily/product/models/session_feedback_model.dart';
import 'package:speakdaily/product/services/speech/sound_level_normalizer.dart';

void main() {
  group('SessionFeedbackModel.fromJson', () {
    test('tolerates missing fields from the AI response', () {
      final feedback = SessionFeedbackModel.fromJson({
        'summary': 'ok',
        'vocabulary': [
          {'word': 'latte', 'meaning': 'sütlü kahve'},
        ],
      });
      expect(feedback.summary, 'ok');
      expect(feedback.grammarMistakes, isEmpty);
      expect(feedback.practiceTips, isEmpty);
      expect(feedback.vocabulary.single.word, 'latte');
      expect(feedback.vocabulary.single.example, isEmpty);
    });

    test('round-trips through toJson', () {
      final feedback = SessionFeedbackModel.fromJson({
        'summary': 's',
        'grammarMistakes': [
          {'original': 'a', 'correction': 'b', 'explanation': 'c'},
        ],
        'practiceTips': ['tip'],
      });
      expect(SessionFeedbackModel.fromJson(feedback.toJson()), feedback);
    });
  });

  group('ModelSettingsModel.parseThinkingLevel', () {
    test('parses known levels case-insensitively', () {
      expect(ModelSettingsModel.parseThinkingLevel('LOW'), ThinkingLevel.low);
      expect(
        ModelSettingsModel.parseThinkingLevel(' minimal '),
        ThinkingLevel.minimal,
      );
    });

    test('falls back to the model default for unknown values', () {
      expect(ModelSettingsModel.parseThinkingLevel('default'), isNull);
      expect(ModelSettingsModel.parseThinkingLevel('turbo'), isNull);
    });

    test('fallback uses the low thinking level', () {
      expect(
        ModelSettingsModel.fallback().chatThinkingLevel,
        ThinkingLevel.low,
      );
    });
  });

  test('SoundLevelNormalizer maps observed range to 0..1', () {
    final normalizer = SoundLevelNormalizer();
    expect(normalizer.normalize(-2), 0);
    expect(normalizer.normalize(10), 1);
    expect(normalizer.normalize(4), closeTo(0.5, 0.001));
    expect(normalizer.normalize(-50), 0);
    expect(normalizer.normalize(10), 1);
  });
}
