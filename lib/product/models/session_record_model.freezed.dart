// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_record_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SessionRecordModel {

 String get id; String get scenarioId; String get level; int get turnCount; int get durationSeconds; SessionFeedbackModel? get feedback;@JsonKey(fromJson: FirebaseModelHelper.timestampToDateTime, toJson: FirebaseModelHelper.dateTimeToTimestamp) DateTime? get completedAt;
/// Create a copy of SessionRecordModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionRecordModelCopyWith<SessionRecordModel> get copyWith => _$SessionRecordModelCopyWithImpl<SessionRecordModel>(this as SessionRecordModel, _$identity);

  /// Serializes this SessionRecordModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SessionRecordModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionRecordModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.scenarioId, _this.scenarioId) || other.scenarioId == _this.scenarioId)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.turnCount, _this.turnCount) || other.turnCount == _this.turnCount)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&(identical(other.feedback, _this.feedback) || other.feedback == _this.feedback)&&(identical(other.completedAt, _this.completedAt) || other.completedAt == _this.completedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SessionRecordModel;
  return Object.hash(runtimeType,_this.id,_this.scenarioId,_this.level,_this.turnCount,_this.durationSeconds,_this.feedback,_this.completedAt);
}

@override
String toString() {
  final _this = this as SessionRecordModel;
  return 'SessionRecordModel(id: ${_this.id}, scenarioId: ${_this.scenarioId}, level: ${_this.level}, turnCount: ${_this.turnCount}, durationSeconds: ${_this.durationSeconds}, feedback: ${_this.feedback}, completedAt: ${_this.completedAt})';
}


}

/// @nodoc
abstract mixin class $SessionRecordModelCopyWith<$Res>  {
  factory $SessionRecordModelCopyWith(SessionRecordModel value, $Res Function(SessionRecordModel) _then) = _$SessionRecordModelCopyWithImpl;
@useResult
$Res call({
 String id, String scenarioId, String level, int turnCount, int durationSeconds, SessionFeedbackModel? feedback,@JsonKey(fromJson: FirebaseModelHelper.timestampToDateTime, toJson: FirebaseModelHelper.dateTimeToTimestamp) DateTime? completedAt
});


$SessionFeedbackModelCopyWith<$Res>? get feedback;

}
/// @nodoc
class _$SessionRecordModelCopyWithImpl<$Res>
    implements $SessionRecordModelCopyWith<$Res> {
  _$SessionRecordModelCopyWithImpl(this._self, this._then);

  final SessionRecordModel _self;
  final $Res Function(SessionRecordModel) _then;

/// Create a copy of SessionRecordModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? scenarioId = null,Object? level = null,Object? turnCount = null,Object? durationSeconds = null,Object? feedback = freezed,Object? completedAt = freezed,}) {
  return _then(SessionRecordModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,scenarioId: null == scenarioId ? _self.scenarioId : scenarioId // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,turnCount: null == turnCount ? _self.turnCount : turnCount // ignore: cast_nullable_to_non_nullable
as int,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as SessionFeedbackModel?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of SessionRecordModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionFeedbackModelCopyWith<$Res>? get feedback {
    if (_self.feedback == null) {
    return null;
  }

  return $SessionFeedbackModelCopyWith<$Res>(_self.feedback!, (value) {
    return _then(_self.copyWith(feedback: value));
  });
}
}


/// Adds pattern-matching-related methods to [SessionRecordModel].
extension SessionRecordModelPatterns on SessionRecordModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionRecordModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionRecordModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionRecordModel value)  $default,){
final _that = this;
switch (_that) {
case _SessionRecordModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionRecordModel value)?  $default,){
final _that = this;
switch (_that) {
case _SessionRecordModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String scenarioId,  String level,  int turnCount,  int durationSeconds,  SessionFeedbackModel? feedback, @JsonKey(fromJson: FirebaseModelHelper.timestampToDateTime, toJson: FirebaseModelHelper.dateTimeToTimestamp)  DateTime? completedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionRecordModel() when $default != null:
return $default(_that.id,_that.scenarioId,_that.level,_that.turnCount,_that.durationSeconds,_that.feedback,_that.completedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String scenarioId,  String level,  int turnCount,  int durationSeconds,  SessionFeedbackModel? feedback, @JsonKey(fromJson: FirebaseModelHelper.timestampToDateTime, toJson: FirebaseModelHelper.dateTimeToTimestamp)  DateTime? completedAt)  $default,) {final _that = this;
switch (_that) {
case _SessionRecordModel():
return $default(_that.id,_that.scenarioId,_that.level,_that.turnCount,_that.durationSeconds,_that.feedback,_that.completedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String scenarioId,  String level,  int turnCount,  int durationSeconds,  SessionFeedbackModel? feedback, @JsonKey(fromJson: FirebaseModelHelper.timestampToDateTime, toJson: FirebaseModelHelper.dateTimeToTimestamp)  DateTime? completedAt)?  $default,) {final _that = this;
switch (_that) {
case _SessionRecordModel() when $default != null:
return $default(_that.id,_that.scenarioId,_that.level,_that.turnCount,_that.durationSeconds,_that.feedback,_that.completedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SessionRecordModel extends SessionRecordModel {
  const _SessionRecordModel({required this.id, required this.scenarioId, this.level = '', this.turnCount = 0, this.durationSeconds = 0, this.feedback, @JsonKey(fromJson: FirebaseModelHelper.timestampToDateTime, toJson: FirebaseModelHelper.dateTimeToTimestamp) this.completedAt}): super._();
  factory _SessionRecordModel.fromJson(Map<String, dynamic> json) => _$SessionRecordModelFromJson(json);

@override final  String id;
@override final  String scenarioId;
@override@JsonKey() final  String level;
@override@JsonKey() final  int turnCount;
@override@JsonKey() final  int durationSeconds;
@override final  SessionFeedbackModel? feedback;
@override@JsonKey(fromJson: FirebaseModelHelper.timestampToDateTime, toJson: FirebaseModelHelper.dateTimeToTimestamp) final  DateTime? completedAt;

/// Create a copy of SessionRecordModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionRecordModelCopyWith<_SessionRecordModel> get copyWith => __$SessionRecordModelCopyWithImpl<_SessionRecordModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionRecordModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionRecordModel&&(identical(other.id, id) || other.id == id)&&(identical(other.scenarioId, scenarioId) || other.scenarioId == scenarioId)&&(identical(other.level, level) || other.level == level)&&(identical(other.turnCount, turnCount) || other.turnCount == turnCount)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.feedback, feedback) || other.feedback == feedback)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,scenarioId,level,turnCount,durationSeconds,feedback,completedAt);
}

@override
String toString() {
    return 'SessionRecordModel(id: $id, scenarioId: $scenarioId, level: $level, turnCount: $turnCount, durationSeconds: $durationSeconds, feedback: $feedback, completedAt: $completedAt)';
}


}

/// @nodoc
abstract mixin class _$SessionRecordModelCopyWith<$Res> implements $SessionRecordModelCopyWith<$Res> {
  factory _$SessionRecordModelCopyWith(_SessionRecordModel value, $Res Function(_SessionRecordModel) _then) = __$SessionRecordModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String scenarioId, String level, int turnCount, int durationSeconds, SessionFeedbackModel? feedback,@JsonKey(fromJson: FirebaseModelHelper.timestampToDateTime, toJson: FirebaseModelHelper.dateTimeToTimestamp) DateTime? completedAt
});


@override $SessionFeedbackModelCopyWith<$Res>? get feedback;

}
/// @nodoc
class __$SessionRecordModelCopyWithImpl<$Res>
    implements _$SessionRecordModelCopyWith<$Res> {
  __$SessionRecordModelCopyWithImpl(this._self, this._then);

  final _SessionRecordModel _self;
  final $Res Function(_SessionRecordModel) _then;

/// Create a copy of SessionRecordModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? scenarioId = null,Object? level = null,Object? turnCount = null,Object? durationSeconds = null,Object? feedback = freezed,Object? completedAt = freezed,}) {
  return _then(_SessionRecordModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,scenarioId: null == scenarioId ? _self.scenarioId : scenarioId // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,turnCount: null == turnCount ? _self.turnCount : turnCount // ignore: cast_nullable_to_non_nullable
as int,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as SessionFeedbackModel?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of SessionRecordModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionFeedbackModelCopyWith<$Res>? get feedback {
    if (_self.feedback == null) {
    return null;
  }

  return $SessionFeedbackModelCopyWith<$Res>(_self.feedback!, (value) {
    return _then(_self.copyWith(feedback: value));
  });
}
}

// dart format on
