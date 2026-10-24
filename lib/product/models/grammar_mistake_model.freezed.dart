// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'grammar_mistake_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GrammarMistakeModel {

 String get original; String get correction; String get explanation;
/// Create a copy of GrammarMistakeModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GrammarMistakeModelCopyWith<GrammarMistakeModel> get copyWith => _$GrammarMistakeModelCopyWithImpl<GrammarMistakeModel>(this as GrammarMistakeModel, _$identity);

  /// Serializes this GrammarMistakeModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GrammarMistakeModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GrammarMistakeModel&&(identical(other.original, _this.original) || other.original == _this.original)&&(identical(other.correction, _this.correction) || other.correction == _this.correction)&&(identical(other.explanation, _this.explanation) || other.explanation == _this.explanation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GrammarMistakeModel;
  return Object.hash(runtimeType,_this.original,_this.correction,_this.explanation);
}

@override
String toString() {
  final _this = this as GrammarMistakeModel;
  return 'GrammarMistakeModel(original: ${_this.original}, correction: ${_this.correction}, explanation: ${_this.explanation})';
}


}

/// @nodoc
abstract mixin class $GrammarMistakeModelCopyWith<$Res>  {
  factory $GrammarMistakeModelCopyWith(GrammarMistakeModel value, $Res Function(GrammarMistakeModel) _then) = _$GrammarMistakeModelCopyWithImpl;
@useResult
$Res call({
 String original, String correction, String explanation
});




}
/// @nodoc
class _$GrammarMistakeModelCopyWithImpl<$Res>
    implements $GrammarMistakeModelCopyWith<$Res> {
  _$GrammarMistakeModelCopyWithImpl(this._self, this._then);

  final GrammarMistakeModel _self;
  final $Res Function(GrammarMistakeModel) _then;

/// Create a copy of GrammarMistakeModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? original = null,Object? correction = null,Object? explanation = null,}) {
  return _then(GrammarMistakeModel(
original: null == original ? _self.original : original // ignore: cast_nullable_to_non_nullable
as String,correction: null == correction ? _self.correction : correction // ignore: cast_nullable_to_non_nullable
as String,explanation: null == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [GrammarMistakeModel].
extension GrammarMistakeModelPatterns on GrammarMistakeModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GrammarMistakeModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GrammarMistakeModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GrammarMistakeModel value)  $default,){
final _that = this;
switch (_that) {
case _GrammarMistakeModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GrammarMistakeModel value)?  $default,){
final _that = this;
switch (_that) {
case _GrammarMistakeModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String original,  String correction,  String explanation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GrammarMistakeModel() when $default != null:
return $default(_that.original,_that.correction,_that.explanation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String original,  String correction,  String explanation)  $default,) {final _that = this;
switch (_that) {
case _GrammarMistakeModel():
return $default(_that.original,_that.correction,_that.explanation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String original,  String correction,  String explanation)?  $default,) {final _that = this;
switch (_that) {
case _GrammarMistakeModel() when $default != null:
return $default(_that.original,_that.correction,_that.explanation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GrammarMistakeModel implements GrammarMistakeModel {
  const _GrammarMistakeModel({this.original = '', this.correction = '', this.explanation = ''});
  factory _GrammarMistakeModel.fromJson(Map<String, dynamic> json) => _$GrammarMistakeModelFromJson(json);

@override@JsonKey() final  String original;
@override@JsonKey() final  String correction;
@override@JsonKey() final  String explanation;

/// Create a copy of GrammarMistakeModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GrammarMistakeModelCopyWith<_GrammarMistakeModel> get copyWith => __$GrammarMistakeModelCopyWithImpl<_GrammarMistakeModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GrammarMistakeModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GrammarMistakeModel&&(identical(other.original, original) || other.original == original)&&(identical(other.correction, correction) || other.correction == correction)&&(identical(other.explanation, explanation) || other.explanation == explanation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,original,correction,explanation);
}

@override
String toString() {
    return 'GrammarMistakeModel(original: $original, correction: $correction, explanation: $explanation)';
}


}

/// @nodoc
abstract mixin class _$GrammarMistakeModelCopyWith<$Res> implements $GrammarMistakeModelCopyWith<$Res> {
  factory _$GrammarMistakeModelCopyWith(_GrammarMistakeModel value, $Res Function(_GrammarMistakeModel) _then) = __$GrammarMistakeModelCopyWithImpl;
@override @useResult
$Res call({
 String original, String correction, String explanation
});




}
/// @nodoc
class __$GrammarMistakeModelCopyWithImpl<$Res>
    implements _$GrammarMistakeModelCopyWith<$Res> {
  __$GrammarMistakeModelCopyWithImpl(this._self, this._then);

  final _GrammarMistakeModel _self;
  final $Res Function(_GrammarMistakeModel) _then;

/// Create a copy of GrammarMistakeModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? original = null,Object? correction = null,Object? explanation = null,}) {
  return _then(_GrammarMistakeModel(
original: null == original ? _self.original : original // ignore: cast_nullable_to_non_nullable
as String,correction: null == correction ? _self.correction : correction // ignore: cast_nullable_to_non_nullable
as String,explanation: null == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
