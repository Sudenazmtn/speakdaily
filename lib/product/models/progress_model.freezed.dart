// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'progress_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProgressModel {

 int get streakDays; int get todaySeconds; int get dailyGoalMinutes; String? get lastPracticeDay;
/// Create a copy of ProgressModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProgressModelCopyWith<ProgressModel> get copyWith => _$ProgressModelCopyWithImpl<ProgressModel>(this as ProgressModel, _$identity);

  /// Serializes this ProgressModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProgressModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProgressModel&&(identical(other.streakDays, _this.streakDays) || other.streakDays == _this.streakDays)&&(identical(other.todaySeconds, _this.todaySeconds) || other.todaySeconds == _this.todaySeconds)&&(identical(other.dailyGoalMinutes, _this.dailyGoalMinutes) || other.dailyGoalMinutes == _this.dailyGoalMinutes)&&(identical(other.lastPracticeDay, _this.lastPracticeDay) || other.lastPracticeDay == _this.lastPracticeDay));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProgressModel;
  return Object.hash(runtimeType,_this.streakDays,_this.todaySeconds,_this.dailyGoalMinutes,_this.lastPracticeDay);
}

@override
String toString() {
  final _this = this as ProgressModel;
  return 'ProgressModel(streakDays: ${_this.streakDays}, todaySeconds: ${_this.todaySeconds}, dailyGoalMinutes: ${_this.dailyGoalMinutes}, lastPracticeDay: ${_this.lastPracticeDay})';
}


}

/// @nodoc
abstract mixin class $ProgressModelCopyWith<$Res>  {
  factory $ProgressModelCopyWith(ProgressModel value, $Res Function(ProgressModel) _then) = _$ProgressModelCopyWithImpl;
@useResult
$Res call({
 int streakDays, int todaySeconds, int dailyGoalMinutes, String? lastPracticeDay
});




}
/// @nodoc
class _$ProgressModelCopyWithImpl<$Res>
    implements $ProgressModelCopyWith<$Res> {
  _$ProgressModelCopyWithImpl(this._self, this._then);

  final ProgressModel _self;
  final $Res Function(ProgressModel) _then;

/// Create a copy of ProgressModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? streakDays = null,Object? todaySeconds = null,Object? dailyGoalMinutes = null,Object? lastPracticeDay = freezed,}) {
  return _then(ProgressModel(
streakDays: null == streakDays ? _self.streakDays : streakDays // ignore: cast_nullable_to_non_nullable
as int,todaySeconds: null == todaySeconds ? _self.todaySeconds : todaySeconds // ignore: cast_nullable_to_non_nullable
as int,dailyGoalMinutes: null == dailyGoalMinutes ? _self.dailyGoalMinutes : dailyGoalMinutes // ignore: cast_nullable_to_non_nullable
as int,lastPracticeDay: freezed == lastPracticeDay ? _self.lastPracticeDay : lastPracticeDay // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProgressModel].
extension ProgressModelPatterns on ProgressModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProgressModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProgressModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProgressModel value)  $default,){
final _that = this;
switch (_that) {
case _ProgressModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProgressModel value)?  $default,){
final _that = this;
switch (_that) {
case _ProgressModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int streakDays,  int todaySeconds,  int dailyGoalMinutes,  String? lastPracticeDay)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProgressModel() when $default != null:
return $default(_that.streakDays,_that.todaySeconds,_that.dailyGoalMinutes,_that.lastPracticeDay);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int streakDays,  int todaySeconds,  int dailyGoalMinutes,  String? lastPracticeDay)  $default,) {final _that = this;
switch (_that) {
case _ProgressModel():
return $default(_that.streakDays,_that.todaySeconds,_that.dailyGoalMinutes,_that.lastPracticeDay);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int streakDays,  int todaySeconds,  int dailyGoalMinutes,  String? lastPracticeDay)?  $default,) {final _that = this;
switch (_that) {
case _ProgressModel() when $default != null:
return $default(_that.streakDays,_that.todaySeconds,_that.dailyGoalMinutes,_that.lastPracticeDay);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProgressModel extends ProgressModel {
  const _ProgressModel({this.streakDays = 0, this.todaySeconds = 0, this.dailyGoalMinutes = AppConstants.dailyGoalMinutes, this.lastPracticeDay}): super._();
  factory _ProgressModel.fromJson(Map<String, dynamic> json) => _$ProgressModelFromJson(json);

@override@JsonKey() final  int streakDays;
@override@JsonKey() final  int todaySeconds;
@override@JsonKey() final  int dailyGoalMinutes;
@override final  String? lastPracticeDay;

/// Create a copy of ProgressModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProgressModelCopyWith<_ProgressModel> get copyWith => __$ProgressModelCopyWithImpl<_ProgressModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProgressModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProgressModel&&(identical(other.streakDays, streakDays) || other.streakDays == streakDays)&&(identical(other.todaySeconds, todaySeconds) || other.todaySeconds == todaySeconds)&&(identical(other.dailyGoalMinutes, dailyGoalMinutes) || other.dailyGoalMinutes == dailyGoalMinutes)&&(identical(other.lastPracticeDay, lastPracticeDay) || other.lastPracticeDay == lastPracticeDay));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,streakDays,todaySeconds,dailyGoalMinutes,lastPracticeDay);
}

@override
String toString() {
    return 'ProgressModel(streakDays: $streakDays, todaySeconds: $todaySeconds, dailyGoalMinutes: $dailyGoalMinutes, lastPracticeDay: $lastPracticeDay)';
}


}

/// @nodoc
abstract mixin class _$ProgressModelCopyWith<$Res> implements $ProgressModelCopyWith<$Res> {
  factory _$ProgressModelCopyWith(_ProgressModel value, $Res Function(_ProgressModel) _then) = __$ProgressModelCopyWithImpl;
@override @useResult
$Res call({
 int streakDays, int todaySeconds, int dailyGoalMinutes, String? lastPracticeDay
});




}
/// @nodoc
class __$ProgressModelCopyWithImpl<$Res>
    implements _$ProgressModelCopyWith<$Res> {
  __$ProgressModelCopyWithImpl(this._self, this._then);

  final _ProgressModel _self;
  final $Res Function(_ProgressModel) _then;

/// Create a copy of ProgressModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? streakDays = null,Object? todaySeconds = null,Object? dailyGoalMinutes = null,Object? lastPracticeDay = freezed,}) {
  return _then(_ProgressModel(
streakDays: null == streakDays ? _self.streakDays : streakDays // ignore: cast_nullable_to_non_nullable
as int,todaySeconds: null == todaySeconds ? _self.todaySeconds : todaySeconds // ignore: cast_nullable_to_non_nullable
as int,dailyGoalMinutes: null == dailyGoalMinutes ? _self.dailyGoalMinutes : dailyGoalMinutes // ignore: cast_nullable_to_non_nullable
as int,lastPracticeDay: freezed == lastPracticeDay ? _self.lastPracticeDay : lastPracticeDay // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
