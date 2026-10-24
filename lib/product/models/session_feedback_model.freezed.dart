// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_feedback_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SessionFeedbackModel {

 String get summary; List<GrammarMistakeModel> get grammarMistakes; List<NaturalAlternativeModel> get naturalAlternatives; List<VocabularyItemModel> get vocabulary; List<String> get practiceTips;
/// Create a copy of SessionFeedbackModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionFeedbackModelCopyWith<SessionFeedbackModel> get copyWith => _$SessionFeedbackModelCopyWithImpl<SessionFeedbackModel>(this as SessionFeedbackModel, _$identity);

  /// Serializes this SessionFeedbackModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SessionFeedbackModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionFeedbackModel&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&const DeepCollectionEquality().equals(other.grammarMistakes, _this.grammarMistakes)&&const DeepCollectionEquality().equals(other.naturalAlternatives, _this.naturalAlternatives)&&const DeepCollectionEquality().equals(other.vocabulary, _this.vocabulary)&&const DeepCollectionEquality().equals(other.practiceTips, _this.practiceTips));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SessionFeedbackModel;
  return Object.hash(runtimeType,_this.summary,const DeepCollectionEquality().hash(_this.grammarMistakes),const DeepCollectionEquality().hash(_this.naturalAlternatives),const DeepCollectionEquality().hash(_this.vocabulary),const DeepCollectionEquality().hash(_this.practiceTips));
}

@override
String toString() {
  final _this = this as SessionFeedbackModel;
  return 'SessionFeedbackModel(summary: ${_this.summary}, grammarMistakes: ${_this.grammarMistakes}, naturalAlternatives: ${_this.naturalAlternatives}, vocabulary: ${_this.vocabulary}, practiceTips: ${_this.practiceTips})';
}


}

/// @nodoc
abstract mixin class $SessionFeedbackModelCopyWith<$Res>  {
  factory $SessionFeedbackModelCopyWith(SessionFeedbackModel value, $Res Function(SessionFeedbackModel) _then) = _$SessionFeedbackModelCopyWithImpl;
@useResult
$Res call({
 String summary, List<GrammarMistakeModel> grammarMistakes, List<NaturalAlternativeModel> naturalAlternatives, List<VocabularyItemModel> vocabulary, List<String> practiceTips
});




}
/// @nodoc
class _$SessionFeedbackModelCopyWithImpl<$Res>
    implements $SessionFeedbackModelCopyWith<$Res> {
  _$SessionFeedbackModelCopyWithImpl(this._self, this._then);

  final SessionFeedbackModel _self;
  final $Res Function(SessionFeedbackModel) _then;

/// Create a copy of SessionFeedbackModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? summary = null,Object? grammarMistakes = null,Object? naturalAlternatives = null,Object? vocabulary = null,Object? practiceTips = null,}) {
  return _then(SessionFeedbackModel(
summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,grammarMistakes: null == grammarMistakes ? _self.grammarMistakes : grammarMistakes // ignore: cast_nullable_to_non_nullable
as List<GrammarMistakeModel>,naturalAlternatives: null == naturalAlternatives ? _self.naturalAlternatives : naturalAlternatives // ignore: cast_nullable_to_non_nullable
as List<NaturalAlternativeModel>,vocabulary: null == vocabulary ? _self.vocabulary : vocabulary // ignore: cast_nullable_to_non_nullable
as List<VocabularyItemModel>,practiceTips: null == practiceTips ? _self.practiceTips : practiceTips // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionFeedbackModel].
extension SessionFeedbackModelPatterns on SessionFeedbackModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionFeedbackModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionFeedbackModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionFeedbackModel value)  $default,){
final _that = this;
switch (_that) {
case _SessionFeedbackModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionFeedbackModel value)?  $default,){
final _that = this;
switch (_that) {
case _SessionFeedbackModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String summary,  List<GrammarMistakeModel> grammarMistakes,  List<NaturalAlternativeModel> naturalAlternatives,  List<VocabularyItemModel> vocabulary,  List<String> practiceTips)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionFeedbackModel() when $default != null:
return $default(_that.summary,_that.grammarMistakes,_that.naturalAlternatives,_that.vocabulary,_that.practiceTips);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String summary,  List<GrammarMistakeModel> grammarMistakes,  List<NaturalAlternativeModel> naturalAlternatives,  List<VocabularyItemModel> vocabulary,  List<String> practiceTips)  $default,) {final _that = this;
switch (_that) {
case _SessionFeedbackModel():
return $default(_that.summary,_that.grammarMistakes,_that.naturalAlternatives,_that.vocabulary,_that.practiceTips);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String summary,  List<GrammarMistakeModel> grammarMistakes,  List<NaturalAlternativeModel> naturalAlternatives,  List<VocabularyItemModel> vocabulary,  List<String> practiceTips)?  $default,) {final _that = this;
switch (_that) {
case _SessionFeedbackModel() when $default != null:
return $default(_that.summary,_that.grammarMistakes,_that.naturalAlternatives,_that.vocabulary,_that.practiceTips);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SessionFeedbackModel implements SessionFeedbackModel {
  const _SessionFeedbackModel({this.summary = '',  List<GrammarMistakeModel> grammarMistakes = const <GrammarMistakeModel>[],  List<NaturalAlternativeModel> naturalAlternatives = const <NaturalAlternativeModel>[],  List<VocabularyItemModel> vocabulary = const <VocabularyItemModel>[],  List<String> practiceTips = const <String>[]}): _grammarMistakes = grammarMistakes,_naturalAlternatives = naturalAlternatives,_vocabulary = vocabulary,_practiceTips = practiceTips;
  factory _SessionFeedbackModel.fromJson(Map<String, dynamic> json) => _$SessionFeedbackModelFromJson(json);

@override@JsonKey() final  String summary;
 final  List<GrammarMistakeModel> _grammarMistakes;
@override@JsonKey() List<GrammarMistakeModel> get grammarMistakes {
  if (_grammarMistakes is EqualUnmodifiableListView) return _grammarMistakes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_grammarMistakes);
}

 final  List<NaturalAlternativeModel> _naturalAlternatives;
@override@JsonKey() List<NaturalAlternativeModel> get naturalAlternatives {
  if (_naturalAlternatives is EqualUnmodifiableListView) return _naturalAlternatives;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_naturalAlternatives);
}

 final  List<VocabularyItemModel> _vocabulary;
@override@JsonKey() List<VocabularyItemModel> get vocabulary {
  if (_vocabulary is EqualUnmodifiableListView) return _vocabulary;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_vocabulary);
}

 final  List<String> _practiceTips;
@override@JsonKey() List<String> get practiceTips {
  if (_practiceTips is EqualUnmodifiableListView) return _practiceTips;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_practiceTips);
}


/// Create a copy of SessionFeedbackModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionFeedbackModelCopyWith<_SessionFeedbackModel> get copyWith => __$SessionFeedbackModelCopyWithImpl<_SessionFeedbackModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionFeedbackModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionFeedbackModel&&(identical(other.summary, summary) || other.summary == summary)&&const DeepCollectionEquality().equals(other.grammarMistakes, _grammarMistakes)&&const DeepCollectionEquality().equals(other.naturalAlternatives, _naturalAlternatives)&&const DeepCollectionEquality().equals(other.vocabulary, _vocabulary)&&const DeepCollectionEquality().equals(other.practiceTips, _practiceTips));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,summary,const DeepCollectionEquality().hash(_grammarMistakes),const DeepCollectionEquality().hash(_naturalAlternatives),const DeepCollectionEquality().hash(_vocabulary),const DeepCollectionEquality().hash(_practiceTips));
}

@override
String toString() {
    return 'SessionFeedbackModel(summary: $summary, grammarMistakes: $grammarMistakes, naturalAlternatives: $naturalAlternatives, vocabulary: $vocabulary, practiceTips: $practiceTips)';
}


}

/// @nodoc
abstract mixin class _$SessionFeedbackModelCopyWith<$Res> implements $SessionFeedbackModelCopyWith<$Res> {
  factory _$SessionFeedbackModelCopyWith(_SessionFeedbackModel value, $Res Function(_SessionFeedbackModel) _then) = __$SessionFeedbackModelCopyWithImpl;
@override @useResult
$Res call({
 String summary, List<GrammarMistakeModel> grammarMistakes, List<NaturalAlternativeModel> naturalAlternatives, List<VocabularyItemModel> vocabulary, List<String> practiceTips
});




}
/// @nodoc
class __$SessionFeedbackModelCopyWithImpl<$Res>
    implements _$SessionFeedbackModelCopyWith<$Res> {
  __$SessionFeedbackModelCopyWithImpl(this._self, this._then);

  final _SessionFeedbackModel _self;
  final $Res Function(_SessionFeedbackModel) _then;

/// Create a copy of SessionFeedbackModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? summary = null,Object? grammarMistakes = null,Object? naturalAlternatives = null,Object? vocabulary = null,Object? practiceTips = null,}) {
  return _then(_SessionFeedbackModel(
summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,grammarMistakes: null == grammarMistakes ? _self._grammarMistakes : grammarMistakes // ignore: cast_nullable_to_non_nullable
as List<GrammarMistakeModel>,naturalAlternatives: null == naturalAlternatives ? _self._naturalAlternatives : naturalAlternatives // ignore: cast_nullable_to_non_nullable
as List<NaturalAlternativeModel>,vocabulary: null == vocabulary ? _self._vocabulary : vocabulary // ignore: cast_nullable_to_non_nullable
as List<VocabularyItemModel>,practiceTips: null == practiceTips ? _self._practiceTips : practiceTips // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
