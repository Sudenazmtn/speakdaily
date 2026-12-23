// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'model_settings_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ModelSettingsModel {

 String get chatModel; String get feedbackModel; String get fallbackModel; ThinkingLevel? get chatThinkingLevel; String get voiceModel; String get voiceName;
/// Create a copy of ModelSettingsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ModelSettingsModelCopyWith<ModelSettingsModel> get copyWith => _$ModelSettingsModelCopyWithImpl<ModelSettingsModel>(this as ModelSettingsModel, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ModelSettingsModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ModelSettingsModel&&(identical(other.chatModel, _this.chatModel) || other.chatModel == _this.chatModel)&&(identical(other.feedbackModel, _this.feedbackModel) || other.feedbackModel == _this.feedbackModel)&&(identical(other.fallbackModel, _this.fallbackModel) || other.fallbackModel == _this.fallbackModel)&&(identical(other.chatThinkingLevel, _this.chatThinkingLevel) || other.chatThinkingLevel == _this.chatThinkingLevel)&&(identical(other.voiceModel, _this.voiceModel) || other.voiceModel == _this.voiceModel)&&(identical(other.voiceName, _this.voiceName) || other.voiceName == _this.voiceName));
}


@override
int get hashCode {
  final _this = this as ModelSettingsModel;
  return Object.hash(runtimeType,_this.chatModel,_this.feedbackModel,_this.fallbackModel,_this.chatThinkingLevel,_this.voiceModel,_this.voiceName);
}

@override
String toString() {
  final _this = this as ModelSettingsModel;
  return 'ModelSettingsModel(chatModel: ${_this.chatModel}, feedbackModel: ${_this.feedbackModel}, fallbackModel: ${_this.fallbackModel}, chatThinkingLevel: ${_this.chatThinkingLevel}, voiceModel: ${_this.voiceModel}, voiceName: ${_this.voiceName})';
}


}

/// @nodoc
abstract mixin class $ModelSettingsModelCopyWith<$Res>  {
  factory $ModelSettingsModelCopyWith(ModelSettingsModel value, $Res Function(ModelSettingsModel) _then) = _$ModelSettingsModelCopyWithImpl;
@useResult
$Res call({
 String chatModel, String feedbackModel, String fallbackModel, ThinkingLevel? chatThinkingLevel, String voiceModel, String voiceName
});




}
/// @nodoc
class _$ModelSettingsModelCopyWithImpl<$Res>
    implements $ModelSettingsModelCopyWith<$Res> {
  _$ModelSettingsModelCopyWithImpl(this._self, this._then);

  final ModelSettingsModel _self;
  final $Res Function(ModelSettingsModel) _then;

/// Create a copy of ModelSettingsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chatModel = null,Object? feedbackModel = null,Object? fallbackModel = null,Object? chatThinkingLevel = freezed,Object? voiceModel = null,Object? voiceName = null,}) {
  return _then(ModelSettingsModel(
chatModel: null == chatModel ? _self.chatModel : chatModel // ignore: cast_nullable_to_non_nullable
as String,feedbackModel: null == feedbackModel ? _self.feedbackModel : feedbackModel // ignore: cast_nullable_to_non_nullable
as String,fallbackModel: null == fallbackModel ? _self.fallbackModel : fallbackModel // ignore: cast_nullable_to_non_nullable
as String,chatThinkingLevel: freezed == chatThinkingLevel ? _self.chatThinkingLevel : chatThinkingLevel // ignore: cast_nullable_to_non_nullable
as ThinkingLevel?,voiceModel: null == voiceModel ? _self.voiceModel : voiceModel // ignore: cast_nullable_to_non_nullable
as String,voiceName: null == voiceName ? _self.voiceName : voiceName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ModelSettingsModel].
extension ModelSettingsModelPatterns on ModelSettingsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ModelSettingsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ModelSettingsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ModelSettingsModel value)  $default,){
final _that = this;
switch (_that) {
case _ModelSettingsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ModelSettingsModel value)?  $default,){
final _that = this;
switch (_that) {
case _ModelSettingsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String chatModel,  String feedbackModel,  String fallbackModel,  ThinkingLevel? chatThinkingLevel,  String voiceModel,  String voiceName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ModelSettingsModel() when $default != null:
return $default(_that.chatModel,_that.feedbackModel,_that.fallbackModel,_that.chatThinkingLevel,_that.voiceModel,_that.voiceName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String chatModel,  String feedbackModel,  String fallbackModel,  ThinkingLevel? chatThinkingLevel,  String voiceModel,  String voiceName)  $default,) {final _that = this;
switch (_that) {
case _ModelSettingsModel():
return $default(_that.chatModel,_that.feedbackModel,_that.fallbackModel,_that.chatThinkingLevel,_that.voiceModel,_that.voiceName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String chatModel,  String feedbackModel,  String fallbackModel,  ThinkingLevel? chatThinkingLevel,  String voiceModel,  String voiceName)?  $default,) {final _that = this;
switch (_that) {
case _ModelSettingsModel() when $default != null:
return $default(_that.chatModel,_that.feedbackModel,_that.fallbackModel,_that.chatThinkingLevel,_that.voiceModel,_that.voiceName);case _:
  return null;

}
}

}

/// @nodoc


class _ModelSettingsModel extends ModelSettingsModel {
  const _ModelSettingsModel({this.chatModel = AppAiConstants.defaultChatModel, this.feedbackModel = AppAiConstants.defaultFeedbackModel, this.fallbackModel = AppAiConstants.defaultFallbackModel, this.chatThinkingLevel, this.voiceModel = AppAiConstants.defaultVoiceModel, this.voiceName = AppAiConstants.defaultVoiceName}): super._();
  

@override@JsonKey() final  String chatModel;
@override@JsonKey() final  String feedbackModel;
@override@JsonKey() final  String fallbackModel;
@override final  ThinkingLevel? chatThinkingLevel;
@override@JsonKey() final  String voiceModel;
@override@JsonKey() final  String voiceName;

/// Create a copy of ModelSettingsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ModelSettingsModelCopyWith<_ModelSettingsModel> get copyWith => __$ModelSettingsModelCopyWithImpl<_ModelSettingsModel>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ModelSettingsModel&&(identical(other.chatModel, chatModel) || other.chatModel == chatModel)&&(identical(other.feedbackModel, feedbackModel) || other.feedbackModel == feedbackModel)&&(identical(other.fallbackModel, fallbackModel) || other.fallbackModel == fallbackModel)&&(identical(other.chatThinkingLevel, chatThinkingLevel) || other.chatThinkingLevel == chatThinkingLevel)&&(identical(other.voiceModel, voiceModel) || other.voiceModel == voiceModel)&&(identical(other.voiceName, voiceName) || other.voiceName == voiceName));
}


@override
int get hashCode {
    return Object.hash(runtimeType,chatModel,feedbackModel,fallbackModel,chatThinkingLevel,voiceModel,voiceName);
}

@override
String toString() {
    return 'ModelSettingsModel(chatModel: $chatModel, feedbackModel: $feedbackModel, fallbackModel: $fallbackModel, chatThinkingLevel: $chatThinkingLevel, voiceModel: $voiceModel, voiceName: $voiceName)';
}


}

/// @nodoc
abstract mixin class _$ModelSettingsModelCopyWith<$Res> implements $ModelSettingsModelCopyWith<$Res> {
  factory _$ModelSettingsModelCopyWith(_ModelSettingsModel value, $Res Function(_ModelSettingsModel) _then) = __$ModelSettingsModelCopyWithImpl;
@override @useResult
$Res call({
 String chatModel, String feedbackModel, String fallbackModel, ThinkingLevel? chatThinkingLevel, String voiceModel, String voiceName
});




}
/// @nodoc
class __$ModelSettingsModelCopyWithImpl<$Res>
    implements _$ModelSettingsModelCopyWith<$Res> {
  __$ModelSettingsModelCopyWithImpl(this._self, this._then);

  final _ModelSettingsModel _self;
  final $Res Function(_ModelSettingsModel) _then;

/// Create a copy of ModelSettingsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chatModel = null,Object? feedbackModel = null,Object? fallbackModel = null,Object? chatThinkingLevel = freezed,Object? voiceModel = null,Object? voiceName = null,}) {
  return _then(_ModelSettingsModel(
chatModel: null == chatModel ? _self.chatModel : chatModel // ignore: cast_nullable_to_non_nullable
as String,feedbackModel: null == feedbackModel ? _self.feedbackModel : feedbackModel // ignore: cast_nullable_to_non_nullable
as String,fallbackModel: null == fallbackModel ? _self.fallbackModel : fallbackModel // ignore: cast_nullable_to_non_nullable
as String,chatThinkingLevel: freezed == chatThinkingLevel ? _self.chatThinkingLevel : chatThinkingLevel // ignore: cast_nullable_to_non_nullable
as ThinkingLevel?,voiceModel: null == voiceModel ? _self.voiceModel : voiceModel // ignore: cast_nullable_to_non_nullable
as String,voiceName: null == voiceName ? _self.voiceName : voiceName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
