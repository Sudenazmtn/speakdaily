import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:speakdaily/product/utils/constants/app_constants.dart';

part 'progress_model.freezed.dart';
part 'progress_model.g.dart';

@freezed
abstract class ProgressModel with _$ProgressModel {
  const factory({
    @Default(0) int streakDays,
    @Default(0) int todaySeconds,
    @Default(AppConstants.dailyGoalMinutes) int dailyGoalMinutes,
    String? lastPracticeDay,
  }) = _ProgressModel;

  const new _();

  factory fromJson(Map<String, dynamic> json) => _$ProgressModelFromJson(json);

  int get todayMinutes => todaySeconds ~/ Duration.secondsPerMinute;

  int get remainingMinutes =>
      (dailyGoalMinutes - todayMinutes).clamp(0, dailyGoalMinutes);

  bool get goalReached => remainingMinutes == 0;

  double get goalProgress => dailyGoalMinutes <= 0
      ? 1
      : (todaySeconds / (dailyGoalMinutes * Duration.secondsPerMinute))
            .clamp(0, 1)
            .toDouble();
}
