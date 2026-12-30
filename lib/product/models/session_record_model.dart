import 'dart:math' as math;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:speakdaily/product/init/data/scenario_catalog.dart';
import 'package:speakdaily/product/models/scenario_model.dart';
import 'package:speakdaily/product/models/session_feedback_model.dart';
import 'package:speakdaily/product/utils/converters/firebase_model_helper.dart';

part 'session_record_model.freezed.dart';
part 'session_record_model.g.dart';

@freezed
abstract class SessionRecordModel with _$SessionRecordModel {
  const factory({
    required String id,
    required String scenarioId,
    @Default('') String level,
    @Default(0) int turnCount,
    @Default(0) int durationSeconds,
    SessionFeedbackModel? feedback,
    @JsonKey(
      fromJson: FirebaseModelHelper.timestampToDateTime,
      toJson: FirebaseModelHelper.dateTimeToTimestamp,
    )
    DateTime? completedAt,
  }) = _SessionRecordModel;

  const new _();

  factory fromJson(Map<String, dynamic> json) =>
      _$SessionRecordModelFromJson(json);

  ScenarioModel? get scenario => ScenarioCatalog.byId(scenarioId);

  int get minutes =>
      math.max(1, (durationSeconds / Duration.secondsPerMinute).round());
}
