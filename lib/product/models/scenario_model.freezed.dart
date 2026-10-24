// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scenario_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ScenarioModel {

 String get id; String get titleKey; String get subtitleKey; String get aiBrief; CefrLevel get level; int get minutes; ScenarioVisual get visual;
/// Create a copy of ScenarioModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScenarioModelCopyWith<ScenarioModel> get copyWith => _$ScenarioModelCopyWithImpl<ScenarioModel>(this as ScenarioModel, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ScenarioModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScenarioModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.titleKey, _this.titleKey) || other.titleKey == _this.titleKey)&&(identical(other.subtitleKey, _this.subtitleKey) || other.subtitleKey == _this.subtitleKey)&&(identical(other.aiBrief, _this.aiBrief) || other.aiBrief == _this.aiBrief)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.minutes, _this.minutes) || other.minutes == _this.minutes)&&(identical(other.visual, _this.visual) || other.visual == _this.visual));
}


@override
int get hashCode {
  final _this = this as ScenarioModel;
  return Object.hash(runtimeType,_this.id,_this.titleKey,_this.subtitleKey,_this.aiBrief,_this.level,_this.minutes,_this.visual);
}

@override
String toString() {
  final _this = this as ScenarioModel;
  return 'ScenarioModel(id: ${_this.id}, titleKey: ${_this.titleKey}, subtitleKey: ${_this.subtitleKey}, aiBrief: ${_this.aiBrief}, level: ${_this.level}, minutes: ${_this.minutes}, visual: ${_this.visual})';
}


}

/// @nodoc
abstract mixin class $ScenarioModelCopyWith<$Res>  {
  factory $ScenarioModelCopyWith(ScenarioModel value, $Res Function(ScenarioModel) _then) = _$ScenarioModelCopyWithImpl;
@useResult
$Res call({
 String id, String titleKey, String subtitleKey, String aiBrief, CefrLevel level, int minutes, ScenarioVisual visual
});




}
/// @nodoc
class _$ScenarioModelCopyWithImpl<$Res>
    implements $ScenarioModelCopyWith<$Res> {
  _$ScenarioModelCopyWithImpl(this._self, this._then);

  final ScenarioModel _self;
  final $Res Function(ScenarioModel) _then;

/// Create a copy of ScenarioModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? titleKey = null,Object? subtitleKey = null,Object? aiBrief = null,Object? level = null,Object? minutes = null,Object? visual = null,}) {
  return _then(ScenarioModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,titleKey: null == titleKey ? _self.titleKey : titleKey // ignore: cast_nullable_to_non_nullable
as String,subtitleKey: null == subtitleKey ? _self.subtitleKey : subtitleKey // ignore: cast_nullable_to_non_nullable
as String,aiBrief: null == aiBrief ? _self.aiBrief : aiBrief // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as CefrLevel,minutes: null == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int,visual: null == visual ? _self.visual : visual // ignore: cast_nullable_to_non_nullable
as ScenarioVisual,
  ));
}

}


/// Adds pattern-matching-related methods to [ScenarioModel].
extension ScenarioModelPatterns on ScenarioModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScenarioModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScenarioModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScenarioModel value)  $default,){
final _that = this;
switch (_that) {
case _ScenarioModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScenarioModel value)?  $default,){
final _that = this;
switch (_that) {
case _ScenarioModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String titleKey,  String subtitleKey,  String aiBrief,  CefrLevel level,  int minutes,  ScenarioVisual visual)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScenarioModel() when $default != null:
return $default(_that.id,_that.titleKey,_that.subtitleKey,_that.aiBrief,_that.level,_that.minutes,_that.visual);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String titleKey,  String subtitleKey,  String aiBrief,  CefrLevel level,  int minutes,  ScenarioVisual visual)  $default,) {final _that = this;
switch (_that) {
case _ScenarioModel():
return $default(_that.id,_that.titleKey,_that.subtitleKey,_that.aiBrief,_that.level,_that.minutes,_that.visual);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String titleKey,  String subtitleKey,  String aiBrief,  CefrLevel level,  int minutes,  ScenarioVisual visual)?  $default,) {final _that = this;
switch (_that) {
case _ScenarioModel() when $default != null:
return $default(_that.id,_that.titleKey,_that.subtitleKey,_that.aiBrief,_that.level,_that.minutes,_that.visual);case _:
  return null;

}
}

}

/// @nodoc


class _ScenarioModel implements ScenarioModel {
  const _ScenarioModel({required this.id, required this.titleKey, required this.subtitleKey, required this.aiBrief, required this.level, required this.minutes, required this.visual});
  

@override final  String id;
@override final  String titleKey;
@override final  String subtitleKey;
@override final  String aiBrief;
@override final  CefrLevel level;
@override final  int minutes;
@override final  ScenarioVisual visual;

/// Create a copy of ScenarioModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScenarioModelCopyWith<_ScenarioModel> get copyWith => __$ScenarioModelCopyWithImpl<_ScenarioModel>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScenarioModel&&(identical(other.id, id) || other.id == id)&&(identical(other.titleKey, titleKey) || other.titleKey == titleKey)&&(identical(other.subtitleKey, subtitleKey) || other.subtitleKey == subtitleKey)&&(identical(other.aiBrief, aiBrief) || other.aiBrief == aiBrief)&&(identical(other.level, level) || other.level == level)&&(identical(other.minutes, minutes) || other.minutes == minutes)&&(identical(other.visual, visual) || other.visual == visual));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,titleKey,subtitleKey,aiBrief,level,minutes,visual);
}

@override
String toString() {
    return 'ScenarioModel(id: $id, titleKey: $titleKey, subtitleKey: $subtitleKey, aiBrief: $aiBrief, level: $level, minutes: $minutes, visual: $visual)';
}


}

/// @nodoc
abstract mixin class _$ScenarioModelCopyWith<$Res> implements $ScenarioModelCopyWith<$Res> {
  factory _$ScenarioModelCopyWith(_ScenarioModel value, $Res Function(_ScenarioModel) _then) = __$ScenarioModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String titleKey, String subtitleKey, String aiBrief, CefrLevel level, int minutes, ScenarioVisual visual
});




}
/// @nodoc
class __$ScenarioModelCopyWithImpl<$Res>
    implements _$ScenarioModelCopyWith<$Res> {
  __$ScenarioModelCopyWithImpl(this._self, this._then);

  final _ScenarioModel _self;
  final $Res Function(_ScenarioModel) _then;

/// Create a copy of ScenarioModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? titleKey = null,Object? subtitleKey = null,Object? aiBrief = null,Object? level = null,Object? minutes = null,Object? visual = null,}) {
  return _then(_ScenarioModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,titleKey: null == titleKey ? _self.titleKey : titleKey // ignore: cast_nullable_to_non_nullable
as String,subtitleKey: null == subtitleKey ? _self.subtitleKey : subtitleKey // ignore: cast_nullable_to_non_nullable
as String,aiBrief: null == aiBrief ? _self.aiBrief : aiBrief // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as CefrLevel,minutes: null == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int,visual: null == visual ? _self.visual : visual // ignore: cast_nullable_to_non_nullable
as ScenarioVisual,
  ));
}


}

// dart format on
