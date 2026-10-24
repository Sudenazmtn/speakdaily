// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'progress_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProgressModel _$ProgressModelFromJson(Map<String, dynamic> json) =>
    _ProgressModel(
      streakDays: (json['streakDays'] as num?)?.toInt() ?? 0,
      todaySeconds: (json['todaySeconds'] as num?)?.toInt() ?? 0,
      dailyGoalMinutes:
          (json['dailyGoalMinutes'] as num?)?.toInt() ??
          AppConstants.dailyGoalMinutes,
      lastPracticeDay: json['lastPracticeDay'] as String?,
    );

Map<String, dynamic> _$ProgressModelToJson(_ProgressModel instance) =>
    <String, dynamic>{
      'streakDays': instance.streakDays,
      'todaySeconds': instance.todaySeconds,
      'dailyGoalMinutes': instance.dailyGoalMinutes,
      'lastPracticeDay': instance.lastPracticeDay,
    };
