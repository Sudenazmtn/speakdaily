// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vocabulary_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VocabularyItemModel {

 String get word; String get meaning; String get example;
/// Create a copy of VocabularyItemModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VocabularyItemModelCopyWith<VocabularyItemModel> get copyWith => _$VocabularyItemModelCopyWithImpl<VocabularyItemModel>(this as VocabularyItemModel, _$identity);

  /// Serializes this VocabularyItemModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VocabularyItemModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VocabularyItemModel&&(identical(other.word, _this.word) || other.word == _this.word)&&(identical(other.meaning, _this.meaning) || other.meaning == _this.meaning)&&(identical(other.example, _this.example) || other.example == _this.example));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VocabularyItemModel;
  return Object.hash(runtimeType,_this.word,_this.meaning,_this.example);
}

@override
String toString() {
  final _this = this as VocabularyItemModel;
  return 'VocabularyItemModel(word: ${_this.word}, meaning: ${_this.meaning}, example: ${_this.example})';
}


}

/// @nodoc
abstract mixin class $VocabularyItemModelCopyWith<$Res>  {
  factory $VocabularyItemModelCopyWith(VocabularyItemModel value, $Res Function(VocabularyItemModel) _then) = _$VocabularyItemModelCopyWithImpl;
@useResult
$Res call({
 String word, String meaning, String example
});




}
/// @nodoc
class _$VocabularyItemModelCopyWithImpl<$Res>
    implements $VocabularyItemModelCopyWith<$Res> {
  _$VocabularyItemModelCopyWithImpl(this._self, this._then);

  final VocabularyItemModel _self;
  final $Res Function(VocabularyItemModel) _then;

/// Create a copy of VocabularyItemModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? word = null,Object? meaning = null,Object? example = null,}) {
  return _then(VocabularyItemModel(
word: null == word ? _self.word : word // ignore: cast_nullable_to_non_nullable
as String,meaning: null == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as String,example: null == example ? _self.example : example // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [VocabularyItemModel].
extension VocabularyItemModelPatterns on VocabularyItemModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VocabularyItemModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VocabularyItemModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VocabularyItemModel value)  $default,){
final _that = this;
switch (_that) {
case _VocabularyItemModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VocabularyItemModel value)?  $default,){
final _that = this;
switch (_that) {
case _VocabularyItemModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String word,  String meaning,  String example)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VocabularyItemModel() when $default != null:
return $default(_that.word,_that.meaning,_that.example);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String word,  String meaning,  String example)  $default,) {final _that = this;
switch (_that) {
case _VocabularyItemModel():
return $default(_that.word,_that.meaning,_that.example);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String word,  String meaning,  String example)?  $default,) {final _that = this;
switch (_that) {
case _VocabularyItemModel() when $default != null:
return $default(_that.word,_that.meaning,_that.example);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VocabularyItemModel implements VocabularyItemModel {
  const _VocabularyItemModel({this.word = '', this.meaning = '', this.example = ''});
  factory _VocabularyItemModel.fromJson(Map<String, dynamic> json) => _$VocabularyItemModelFromJson(json);

@override@JsonKey() final  String word;
@override@JsonKey() final  String meaning;
@override@JsonKey() final  String example;

/// Create a copy of VocabularyItemModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VocabularyItemModelCopyWith<_VocabularyItemModel> get copyWith => __$VocabularyItemModelCopyWithImpl<_VocabularyItemModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VocabularyItemModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VocabularyItemModel&&(identical(other.word, word) || other.word == word)&&(identical(other.meaning, meaning) || other.meaning == meaning)&&(identical(other.example, example) || other.example == example));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,word,meaning,example);
}

@override
String toString() {
    return 'VocabularyItemModel(word: $word, meaning: $meaning, example: $example)';
}


}

/// @nodoc
abstract mixin class _$VocabularyItemModelCopyWith<$Res> implements $VocabularyItemModelCopyWith<$Res> {
  factory _$VocabularyItemModelCopyWith(_VocabularyItemModel value, $Res Function(_VocabularyItemModel) _then) = __$VocabularyItemModelCopyWithImpl;
@override @useResult
$Res call({
 String word, String meaning, String example
});




}
/// @nodoc
class __$VocabularyItemModelCopyWithImpl<$Res>
    implements _$VocabularyItemModelCopyWith<$Res> {
  __$VocabularyItemModelCopyWithImpl(this._self, this._then);

  final _VocabularyItemModel _self;
  final $Res Function(_VocabularyItemModel) _then;

/// Create a copy of VocabularyItemModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? word = null,Object? meaning = null,Object? example = null,}) {
  return _then(_VocabularyItemModel(
word: null == word ? _self.word : word // ignore: cast_nullable_to_non_nullable
as String,meaning: null == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as String,example: null == example ? _self.example : example // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
