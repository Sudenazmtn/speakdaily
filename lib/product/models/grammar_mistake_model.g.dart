// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grammar_mistake_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GrammarMistakeModel _$GrammarMistakeModelFromJson(Map<String, dynamic> json) =>
    _GrammarMistakeModel(
      original: json['original'] as String? ?? '',
      correction: json['correction'] as String? ?? '',
      explanation: json['explanation'] as String? ?? '',
    );

Map<String, dynamic> _$GrammarMistakeModelToJson(
  _GrammarMistakeModel instance,
) => <String, dynamic>{
  'original': instance.original,
  'correction': instance.correction,
  'explanation': instance.explanation,
};
