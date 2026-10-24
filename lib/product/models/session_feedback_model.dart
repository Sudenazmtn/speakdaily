import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:speakdaily/product/models/grammar_mistake_model.dart';
import 'package:speakdaily/product/models/natural_alternative_model.dart';
import 'package:speakdaily/product/models/vocabulary_item_model.dart';

part 'session_feedback_model.freezed.dart';
part 'session_feedback_model.g.dart';

@freezed
abstract class SessionFeedbackModel with _$SessionFeedbackModel {
  const factory({
    @Default('') String summary,
    @Default(<GrammarMistakeModel>[]) List<GrammarMistakeModel> grammarMistakes,
    @Default(<NaturalAlternativeModel>[])
    List<NaturalAlternativeModel> naturalAlternatives,
    @Default(<VocabularyItemModel>[]) List<VocabularyItemModel> vocabulary,
    @Default(<String>[]) List<String> practiceTips,
  }) = _SessionFeedbackModel;

  factory fromJson(Map<String, dynamic> json) =>
      _$SessionFeedbackModelFromJson(json);
}
