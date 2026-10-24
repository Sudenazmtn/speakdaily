import 'package:speakdaily/product/models/progress_model.dart';
import 'package:speakdaily/product/utils/formatters/day_key.dart';

abstract final class StreakCalculator {
  static ProgressModel record(
    ProgressModel current, {
    required DateTime now,
    required Duration practice,
  }) {
    final today = now.dayKey;
    final last = current.lastPracticeDay;
    final practicedToday = last == today;
    final streak = switch (last) {
      _ when practicedToday => current.streakDays < 1 ? 1 : current.streakDays,
      _ when last == now.previousDayKey => current.streakDays + 1,
      _ => 1,
    };
    return current.copyWith(
      streakDays: streak,
      todaySeconds: practicedToday
          ? current.todaySeconds + practice.inSeconds
          : practice.inSeconds,
      lastPracticeDay: today,
    );
  }

  static ProgressModel asOf(ProgressModel stored, {required DateTime now}) {
    final last = stored.lastPracticeDay;
    final practicedToday = last == now.dayKey;
    final streakAlive = practicedToday || last == now.previousDayKey;
    return stored.copyWith(
      todaySeconds: practicedToday ? stored.todaySeconds : 0,
      streakDays: streakAlive ? stored.streakDays : 0,
    );
  }
}
