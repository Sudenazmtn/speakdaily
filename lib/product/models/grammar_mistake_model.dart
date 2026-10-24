import 'package:freezed_annotation/freezed_annotation.dart';

part 'grammar_mistake_model.freezed.dart';
part 'grammar_mistake_model.g.dart';

@freezed
abstract class GrammarMistakeModel with _$GrammarMistakeModel {
  const factory({
    @Default('') String original,
    @Default('') String correction,
    @Default('') String explanation,
  }) = _GrammarMistakeModel;

  factory fromJson(Map<String, dynamic> json) =>
      _$GrammarMistakeModelFromJson(json);
}
