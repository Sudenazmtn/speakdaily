// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'conversation_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ConversationState {

 ViewStatus get status; ConversationPhase get phase; ViewStatus get reportStatus; ViewStatus get saveStatus; List<ChatTurnModel> get turns; String get partialTranscript; bool get speechAvailable; ScenarioModel? get scenario; SessionFeedbackModel? get feedback; String? get pendingRetryText; String? get errorMessage;
/// Create a copy of ConversationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConversationStateCopyWith<ConversationState> get copyWith => _$ConversationStateCopyWithImpl<ConversationState>(this as ConversationState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ConversationState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConversationState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.phase, _this.phase) || other.phase == _this.phase)&&(identical(other.reportStatus, _this.reportStatus) || other.reportStatus == _this.reportStatus)&&(identical(other.saveStatus, _this.saveStatus) || other.saveStatus == _this.saveStatus)&&const DeepCollectionEquality().equals(other.turns, _this.turns)&&(identical(other.partialTranscript, _this.partialTranscript) || other.partialTranscript == _this.partialTranscript)&&(identical(other.speechAvailable, _this.speechAvailable) || other.speechAvailable == _this.speechAvailable)&&(identical(other.scenario, _this.scenario) || other.scenario == _this.scenario)&&(identical(other.feedback, _this.feedback) || other.feedback == _this.feedback)&&(identical(other.pendingRetryText, _this.pendingRetryText) || other.pendingRetryText == _this.pendingRetryText)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as ConversationState;
  return Object.hash(runtimeType,_this.status,_this.phase,_this.reportStatus,_this.saveStatus,const DeepCollectionEquality().hash(_this.turns),_this.partialTranscript,_this.speechAvailable,_this.scenario,_this.feedback,_this.pendingRetryText,_this.errorMessage);
}

@override
String toString() {
  final _this = this as ConversationState;
  return 'ConversationState(status: ${_this.status}, phase: ${_this.phase}, reportStatus: ${_this.reportStatus}, saveStatus: ${_this.saveStatus}, turns: ${_this.turns}, partialTranscript: ${_this.partialTranscript}, speechAvailable: ${_this.speechAvailable}, scenario: ${_this.scenario}, feedback: ${_this.feedback}, pendingRetryText: ${_this.pendingRetryText}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $ConversationStateCopyWith<$Res>  {
  factory $ConversationStateCopyWith(ConversationState value, $Res Function(ConversationState) _then) = _$ConversationStateCopyWithImpl;
@useResult
$Res call({
 ViewStatus status, ConversationPhase phase, ViewStatus reportStatus, ViewStatus saveStatus, List<ChatTurnModel> turns, String partialTranscript, bool speechAvailable, ScenarioModel? scenario, SessionFeedbackModel? feedback, String? pendingRetryText, String? errorMessage
});


$ScenarioModelCopyWith<$Res>? get scenario;$SessionFeedbackModelCopyWith<$Res>? get feedback;

}
/// @nodoc
class _$ConversationStateCopyWithImpl<$Res>
    implements $ConversationStateCopyWith<$Res> {
  _$ConversationStateCopyWithImpl(this._self, this._then);

  final ConversationState _self;
  final $Res Function(ConversationState) _then;

/// Create a copy of ConversationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? phase = null,Object? reportStatus = null,Object? saveStatus = null,Object? turns = null,Object? partialTranscript = null,Object? speechAvailable = null,Object? scenario = freezed,Object? feedback = freezed,Object? pendingRetryText = freezed,Object? errorMessage = freezed,}) {
  return _then(ConversationState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ViewStatus,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as ConversationPhase,reportStatus: null == reportStatus ? _self.reportStatus : reportStatus // ignore: cast_nullable_to_non_nullable
as ViewStatus,saveStatus: null == saveStatus ? _self.saveStatus : saveStatus // ignore: cast_nullable_to_non_nullable
as ViewStatus,turns: null == turns ? _self.turns : turns // ignore: cast_nullable_to_non_nullable
as List<ChatTurnModel>,partialTranscript: null == partialTranscript ? _self.partialTranscript : partialTranscript // ignore: cast_nullable_to_non_nullable
as String,speechAvailable: null == speechAvailable ? _self.speechAvailable : speechAvailable // ignore: cast_nullable_to_non_nullable
as bool,scenario: freezed == scenario ? _self.scenario : scenario // ignore: cast_nullable_to_non_nullable
as ScenarioModel?,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as SessionFeedbackModel?,pendingRetryText: freezed == pendingRetryText ? _self.pendingRetryText : pendingRetryText // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ConversationState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScenarioModelCopyWith<$Res>? get scenario {
    if (_self.scenario == null) {
    return null;
  }

  return $ScenarioModelCopyWith<$Res>(_self.scenario!, (value) {
    return _then(_self.copyWith(scenario: value));
  });
}/// Create a copy of ConversationState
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


/// Adds pattern-matching-related methods to [ConversationState].
extension ConversationStatePatterns on ConversationState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConversationState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConversationState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConversationState value)  $default,){
final _that = this;
switch (_that) {
case _ConversationState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConversationState value)?  $default,){
final _that = this;
switch (_that) {
case _ConversationState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ViewStatus status,  ConversationPhase phase,  ViewStatus reportStatus,  ViewStatus saveStatus,  List<ChatTurnModel> turns,  String partialTranscript,  bool speechAvailable,  ScenarioModel? scenario,  SessionFeedbackModel? feedback,  String? pendingRetryText,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConversationState() when $default != null:
return $default(_that.status,_that.phase,_that.reportStatus,_that.saveStatus,_that.turns,_that.partialTranscript,_that.speechAvailable,_that.scenario,_that.feedback,_that.pendingRetryText,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ViewStatus status,  ConversationPhase phase,  ViewStatus reportStatus,  ViewStatus saveStatus,  List<ChatTurnModel> turns,  String partialTranscript,  bool speechAvailable,  ScenarioModel? scenario,  SessionFeedbackModel? feedback,  String? pendingRetryText,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _ConversationState():
return $default(_that.status,_that.phase,_that.reportStatus,_that.saveStatus,_that.turns,_that.partialTranscript,_that.speechAvailable,_that.scenario,_that.feedback,_that.pendingRetryText,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ViewStatus status,  ConversationPhase phase,  ViewStatus reportStatus,  ViewStatus saveStatus,  List<ChatTurnModel> turns,  String partialTranscript,  bool speechAvailable,  ScenarioModel? scenario,  SessionFeedbackModel? feedback,  String? pendingRetryText,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _ConversationState() when $default != null:
return $default(_that.status,_that.phase,_that.reportStatus,_that.saveStatus,_that.turns,_that.partialTranscript,_that.speechAvailable,_that.scenario,_that.feedback,_that.pendingRetryText,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _ConversationState extends ConversationState {
  const _ConversationState({this.status = ViewStatus.initial, this.phase = ConversationPhase.idle, this.reportStatus = ViewStatus.initial, this.saveStatus = ViewStatus.initial,  List<ChatTurnModel> turns = const <ChatTurnModel>[], this.partialTranscript = '', this.speechAvailable = false, this.scenario, this.feedback, this.pendingRetryText, this.errorMessage}): _turns = turns,super._();
  

@override@JsonKey() final  ViewStatus status;
@override@JsonKey() final  ConversationPhase phase;
@override@JsonKey() final  ViewStatus reportStatus;
@override@JsonKey() final  ViewStatus saveStatus;
 final  List<ChatTurnModel> _turns;
@override@JsonKey() List<ChatTurnModel> get turns {
  if (_turns is EqualUnmodifiableListView) return _turns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_turns);
}

@override@JsonKey() final  String partialTranscript;
@override@JsonKey() final  bool speechAvailable;
@override final  ScenarioModel? scenario;
@override final  SessionFeedbackModel? feedback;
@override final  String? pendingRetryText;
@override final  String? errorMessage;

/// Create a copy of ConversationState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConversationStateCopyWith<_ConversationState> get copyWith => __$ConversationStateCopyWithImpl<_ConversationState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConversationState&&(identical(other.status, status) || other.status == status)&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.reportStatus, reportStatus) || other.reportStatus == reportStatus)&&(identical(other.saveStatus, saveStatus) || other.saveStatus == saveStatus)&&const DeepCollectionEquality().equals(other.turns, _turns)&&(identical(other.partialTranscript, partialTranscript) || other.partialTranscript == partialTranscript)&&(identical(other.speechAvailable, speechAvailable) || other.speechAvailable == speechAvailable)&&(identical(other.scenario, scenario) || other.scenario == scenario)&&(identical(other.feedback, feedback) || other.feedback == feedback)&&(identical(other.pendingRetryText, pendingRetryText) || other.pendingRetryText == pendingRetryText)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,phase,reportStatus,saveStatus,const DeepCollectionEquality().hash(_turns),partialTranscript,speechAvailable,scenario,feedback,pendingRetryText,errorMessage);
}

@override
String toString() {
    return 'ConversationState(status: $status, phase: $phase, reportStatus: $reportStatus, saveStatus: $saveStatus, turns: $turns, partialTranscript: $partialTranscript, speechAvailable: $speechAvailable, scenario: $scenario, feedback: $feedback, pendingRetryText: $pendingRetryText, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$ConversationStateCopyWith<$Res> implements $ConversationStateCopyWith<$Res> {
  factory _$ConversationStateCopyWith(_ConversationState value, $Res Function(_ConversationState) _then) = __$ConversationStateCopyWithImpl;
@override @useResult
$Res call({
 ViewStatus status, ConversationPhase phase, ViewStatus reportStatus, ViewStatus saveStatus, List<ChatTurnModel> turns, String partialTranscript, bool speechAvailable, ScenarioModel? scenario, SessionFeedbackModel? feedback, String? pendingRetryText, String? errorMessage
});


@override $ScenarioModelCopyWith<$Res>? get scenario;@override $SessionFeedbackModelCopyWith<$Res>? get feedback;

}
/// @nodoc
class __$ConversationStateCopyWithImpl<$Res>
    implements _$ConversationStateCopyWith<$Res> {
  __$ConversationStateCopyWithImpl(this._self, this._then);

  final _ConversationState _self;
  final $Res Function(_ConversationState) _then;

/// Create a copy of ConversationState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? phase = null,Object? reportStatus = null,Object? saveStatus = null,Object? turns = null,Object? partialTranscript = null,Object? speechAvailable = null,Object? scenario = freezed,Object? feedback = freezed,Object? pendingRetryText = freezed,Object? errorMessage = freezed,}) {
  return _then(_ConversationState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ViewStatus,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as ConversationPhase,reportStatus: null == reportStatus ? _self.reportStatus : reportStatus // ignore: cast_nullable_to_non_nullable
as ViewStatus,saveStatus: null == saveStatus ? _self.saveStatus : saveStatus // ignore: cast_nullable_to_non_nullable
as ViewStatus,turns: null == turns ? _self._turns : turns // ignore: cast_nullable_to_non_nullable
as List<ChatTurnModel>,partialTranscript: null == partialTranscript ? _self.partialTranscript : partialTranscript // ignore: cast_nullable_to_non_nullable
as String,speechAvailable: null == speechAvailable ? _self.speechAvailable : speechAvailable // ignore: cast_nullable_to_non_nullable
as bool,scenario: freezed == scenario ? _self.scenario : scenario // ignore: cast_nullable_to_non_nullable
as ScenarioModel?,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as SessionFeedbackModel?,pendingRetryText: freezed == pendingRetryText ? _self.pendingRetryText : pendingRetryText // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ConversationState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScenarioModelCopyWith<$Res>? get scenario {
    if (_self.scenario == null) {
    return null;
  }

  return $ScenarioModelCopyWith<$Res>(_self.scenario!, (value) {
    return _then(_self.copyWith(scenario: value));
  });
}/// Create a copy of ConversationState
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
