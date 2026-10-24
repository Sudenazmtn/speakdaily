// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_turn_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChatTurnModel {

 TurnRole get role; String get text;@JsonKey(fromJson: FirebaseModelHelper.timestampToDateTime, toJson: FirebaseModelHelper.dateTimeToTimestamp) DateTime? get createdAt;
/// Create a copy of ChatTurnModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatTurnModelCopyWith<ChatTurnModel> get copyWith => _$ChatTurnModelCopyWithImpl<ChatTurnModel>(this as ChatTurnModel, _$identity);

  /// Serializes this ChatTurnModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChatTurnModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatTurnModel&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChatTurnModel;
  return Object.hash(runtimeType,_this.role,_this.text,_this.createdAt);
}

@override
String toString() {
  final _this = this as ChatTurnModel;
  return 'ChatTurnModel(role: ${_this.role}, text: ${_this.text}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $ChatTurnModelCopyWith<$Res>  {
  factory $ChatTurnModelCopyWith(ChatTurnModel value, $Res Function(ChatTurnModel) _then) = _$ChatTurnModelCopyWithImpl;
@useResult
$Res call({
 TurnRole role, String text,@JsonKey(fromJson: FirebaseModelHelper.timestampToDateTime, toJson: FirebaseModelHelper.dateTimeToTimestamp) DateTime? createdAt
});




}
/// @nodoc
class _$ChatTurnModelCopyWithImpl<$Res>
    implements $ChatTurnModelCopyWith<$Res> {
  _$ChatTurnModelCopyWithImpl(this._self, this._then);

  final ChatTurnModel _self;
  final $Res Function(ChatTurnModel) _then;

/// Create a copy of ChatTurnModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? role = null,Object? text = null,Object? createdAt = freezed,}) {
  return _then(ChatTurnModel(
role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as TurnRole,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatTurnModel].
extension ChatTurnModelPatterns on ChatTurnModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatTurnModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatTurnModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatTurnModel value)  $default,){
final _that = this;
switch (_that) {
case _ChatTurnModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatTurnModel value)?  $default,){
final _that = this;
switch (_that) {
case _ChatTurnModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TurnRole role,  String text, @JsonKey(fromJson: FirebaseModelHelper.timestampToDateTime, toJson: FirebaseModelHelper.dateTimeToTimestamp)  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatTurnModel() when $default != null:
return $default(_that.role,_that.text,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TurnRole role,  String text, @JsonKey(fromJson: FirebaseModelHelper.timestampToDateTime, toJson: FirebaseModelHelper.dateTimeToTimestamp)  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _ChatTurnModel():
return $default(_that.role,_that.text,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TurnRole role,  String text, @JsonKey(fromJson: FirebaseModelHelper.timestampToDateTime, toJson: FirebaseModelHelper.dateTimeToTimestamp)  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _ChatTurnModel() when $default != null:
return $default(_that.role,_that.text,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChatTurnModel extends ChatTurnModel {
  const _ChatTurnModel({required this.role, required this.text, @JsonKey(fromJson: FirebaseModelHelper.timestampToDateTime, toJson: FirebaseModelHelper.dateTimeToTimestamp) this.createdAt}): super._();
  factory _ChatTurnModel.fromJson(Map<String, dynamic> json) => _$ChatTurnModelFromJson(json);

@override final  TurnRole role;
@override final  String text;
@override@JsonKey(fromJson: FirebaseModelHelper.timestampToDateTime, toJson: FirebaseModelHelper.dateTimeToTimestamp) final  DateTime? createdAt;

/// Create a copy of ChatTurnModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatTurnModelCopyWith<_ChatTurnModel> get copyWith => __$ChatTurnModelCopyWithImpl<_ChatTurnModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChatTurnModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatTurnModel&&(identical(other.role, role) || other.role == role)&&(identical(other.text, text) || other.text == text)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,role,text,createdAt);
}

@override
String toString() {
    return 'ChatTurnModel(role: $role, text: $text, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$ChatTurnModelCopyWith<$Res> implements $ChatTurnModelCopyWith<$Res> {
  factory _$ChatTurnModelCopyWith(_ChatTurnModel value, $Res Function(_ChatTurnModel) _then) = __$ChatTurnModelCopyWithImpl;
@override @useResult
$Res call({
 TurnRole role, String text,@JsonKey(fromJson: FirebaseModelHelper.timestampToDateTime, toJson: FirebaseModelHelper.dateTimeToTimestamp) DateTime? createdAt
});




}
/// @nodoc
class __$ChatTurnModelCopyWithImpl<$Res>
    implements _$ChatTurnModelCopyWith<$Res> {
  __$ChatTurnModelCopyWithImpl(this._self, this._then);

  final _ChatTurnModel _self;
  final $Res Function(_ChatTurnModel) _then;

/// Create a copy of ChatTurnModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? role = null,Object? text = null,Object? createdAt = freezed,}) {
  return _then(_ChatTurnModel(
role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as TurnRole,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
