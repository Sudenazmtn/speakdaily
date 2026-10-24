// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'natural_alternative_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NaturalAlternativeModel {

 String get original; String get alternative;
/// Create a copy of NaturalAlternativeModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NaturalAlternativeModelCopyWith<NaturalAlternativeModel> get copyWith => _$NaturalAlternativeModelCopyWithImpl<NaturalAlternativeModel>(this as NaturalAlternativeModel, _$identity);

  /// Serializes this NaturalAlternativeModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NaturalAlternativeModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NaturalAlternativeModel&&(identical(other.original, _this.original) || other.original == _this.original)&&(identical(other.alternative, _this.alternative) || other.alternative == _this.alternative));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NaturalAlternativeModel;
  return Object.hash(runtimeType,_this.original,_this.alternative);
}

@override
String toString() {
  final _this = this as NaturalAlternativeModel;
  return 'NaturalAlternativeModel(original: ${_this.original}, alternative: ${_this.alternative})';
}


}

/// @nodoc
abstract mixin class $NaturalAlternativeModelCopyWith<$Res>  {
  factory $NaturalAlternativeModelCopyWith(NaturalAlternativeModel value, $Res Function(NaturalAlternativeModel) _then) = _$NaturalAlternativeModelCopyWithImpl;
@useResult
$Res call({
 String original, String alternative
});




}
/// @nodoc
class _$NaturalAlternativeModelCopyWithImpl<$Res>
    implements $NaturalAlternativeModelCopyWith<$Res> {
  _$NaturalAlternativeModelCopyWithImpl(this._self, this._then);

  final NaturalAlternativeModel _self;
  final $Res Function(NaturalAlternativeModel) _then;

/// Create a copy of NaturalAlternativeModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? original = null,Object? alternative = null,}) {
  return _then(NaturalAlternativeModel(
original: null == original ? _self.original : original // ignore: cast_nullable_to_non_nullable
as String,alternative: null == alternative ? _self.alternative : alternative // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [NaturalAlternativeModel].
extension NaturalAlternativeModelPatterns on NaturalAlternativeModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NaturalAlternativeModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NaturalAlternativeModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NaturalAlternativeModel value)  $default,){
final _that = this;
switch (_that) {
case _NaturalAlternativeModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NaturalAlternativeModel value)?  $default,){
final _that = this;
switch (_that) {
case _NaturalAlternativeModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String original,  String alternative)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NaturalAlternativeModel() when $default != null:
return $default(_that.original,_that.alternative);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String original,  String alternative)  $default,) {final _that = this;
switch (_that) {
case _NaturalAlternativeModel():
return $default(_that.original,_that.alternative);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String original,  String alternative)?  $default,) {final _that = this;
switch (_that) {
case _NaturalAlternativeModel() when $default != null:
return $default(_that.original,_that.alternative);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NaturalAlternativeModel implements NaturalAlternativeModel {
  const _NaturalAlternativeModel({this.original = '', this.alternative = ''});
  factory _NaturalAlternativeModel.fromJson(Map<String, dynamic> json) => _$NaturalAlternativeModelFromJson(json);

@override@JsonKey() final  String original;
@override@JsonKey() final  String alternative;

/// Create a copy of NaturalAlternativeModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NaturalAlternativeModelCopyWith<_NaturalAlternativeModel> get copyWith => __$NaturalAlternativeModelCopyWithImpl<_NaturalAlternativeModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NaturalAlternativeModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NaturalAlternativeModel&&(identical(other.original, original) || other.original == original)&&(identical(other.alternative, alternative) || other.alternative == alternative));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,original,alternative);
}

@override
String toString() {
    return 'NaturalAlternativeModel(original: $original, alternative: $alternative)';
}


}

/// @nodoc
abstract mixin class _$NaturalAlternativeModelCopyWith<$Res> implements $NaturalAlternativeModelCopyWith<$Res> {
  factory _$NaturalAlternativeModelCopyWith(_NaturalAlternativeModel value, $Res Function(_NaturalAlternativeModel) _then) = __$NaturalAlternativeModelCopyWithImpl;
@override @useResult
$Res call({
 String original, String alternative
});




}
/// @nodoc
class __$NaturalAlternativeModelCopyWithImpl<$Res>
    implements _$NaturalAlternativeModelCopyWith<$Res> {
  __$NaturalAlternativeModelCopyWithImpl(this._self, this._then);

  final _NaturalAlternativeModel _self;
  final $Res Function(_NaturalAlternativeModel) _then;

/// Create a copy of NaturalAlternativeModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? original = null,Object? alternative = null,}) {
  return _then(_NaturalAlternativeModel(
original: null == original ? _self.original : original // ignore: cast_nullable_to_non_nullable
as String,alternative: null == alternative ? _self.alternative : alternative // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
