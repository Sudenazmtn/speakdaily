// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_record_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SessionRecordModel _$SessionRecordModelFromJson(Map<String, dynamic> json) =>
    _SessionRecordModel(
      id: json['id'] as String,
      scenarioId: json['scenarioId'] as String,
      level: json['level'] as String? ?? '',
      turnCount: (json['turnCount'] as num?)?.toInt() ?? 0,
      durationSeconds: (json['durationSeconds'] as num?)?.toInt() ?? 0,
      feedback: json['feedback'] == null
          ? null
          : SessionFeedbackModel.fromJson(
              json['feedback'] as Map<String, dynamic>,
            ),
      completedAt: FirebaseModelHelper.timestampToDateTime(json['completedAt']),
    );

Map<String, dynamic> _$SessionRecordModelToJson(
  _SessionRecordModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'scenarioId': instance.scenarioId,
  'level': instance.level,
  'turnCount': instance.turnCount,
  'durationSeconds': instance.durationSeconds,
  'feedback': instance.feedback?.toJson(),
  'completedAt': FirebaseModelHelper.dateTimeToTimestamp(instance.completedAt),
};
