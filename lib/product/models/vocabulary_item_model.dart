import 'package:freezed_annotation/freezed_annotation.dart';

part 'vocabulary_item_model.freezed.dart';
part 'vocabulary_item_model.g.dart';

@freezed
abstract class VocabularyItemModel with _$VocabularyItemModel {
  const factory({
    @Default('') String word,
    @Default('') String meaning,
    @Default('') String example,
  }) = _VocabularyItemModel;

  factory fromJson(Map<String, dynamic> json) =>
      _$VocabularyItemModelFromJson(json);
}
