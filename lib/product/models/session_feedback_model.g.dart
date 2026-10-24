// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_feedback_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SessionFeedbackModel _$SessionFeedbackModelFromJson(
  Map<String, dynamic> json,
) => _SessionFeedbackModel(
  summary: json['summary'] as String? ?? '',
  grammarMistakes:
      (json['grammarMistakes'] as List<dynamic>?)
          ?.map((e) => GrammarMistakeModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <GrammarMistakeModel>[],
  naturalAlternatives:
      (json['naturalAlternatives'] as List<dynamic>?)
          ?.map(
            (e) => NaturalAlternativeModel.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <NaturalAlternativeModel>[],
  vocabulary:
      (json['vocabulary'] as List<dynamic>?)
          ?.map((e) => VocabularyItemModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <VocabularyItemModel>[],
  practiceTips:
      (json['practiceTips'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
);

Map<String, dynamic> _$SessionFeedbackModelToJson(
  _SessionFeedbackModel instance,
) => <String, dynamic>{
  'summary': instance.summary,
  'grammarMistakes': instance.grammarMistakes.map((e) => e.toJson()).toList(),
  'naturalAlternatives': instance.naturalAlternatives
      .map((e) => e.toJson())
      .toList(),
  'vocabulary': instance.vocabulary.map((e) => e.toJson()).toList(),
  'practiceTips': instance.practiceTips,
};
