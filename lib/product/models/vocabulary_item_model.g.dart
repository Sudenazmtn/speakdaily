// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vocabulary_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VocabularyItemModel _$VocabularyItemModelFromJson(Map<String, dynamic> json) =>
    _VocabularyItemModel(
      word: json['word'] as String? ?? '',
      meaning: json['meaning'] as String? ?? '',
      example: json['example'] as String? ?? '',
    );

Map<String, dynamic> _$VocabularyItemModelToJson(
  _VocabularyItemModel instance,
) => <String, dynamic>{
  'word': instance.word,
  'meaning': instance.meaning,
  'example': instance.example,
};
