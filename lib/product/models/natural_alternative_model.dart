import 'package:freezed_annotation/freezed_annotation.dart';

part 'natural_alternative_model.freezed.dart';
part 'natural_alternative_model.g.dart';

@freezed
abstract class NaturalAlternativeModel with _$NaturalAlternativeModel {
  const factory({
    @Default('') String original,
    @Default('') String alternative,
  }) = _NaturalAlternativeModel;

  factory fromJson(Map<String, dynamic> json) =>
      _$NaturalAlternativeModelFromJson(json);
}
