import 'package:flutter_test/flutter_test.dart';
import 'package:speakdaily/product/models/progress_model.dart';
import 'package:speakdaily/product/utils/formatters/day_key.dart';
import 'package:speakdaily/product/utils/helpers/streak_calculator.dart';

void main() {
  final now = DateTime(2026, 10, 24, 10);
  const fiveMinutes = Duration(minutes: 5);

  group('StreakCalculator.record', () {
    test('first practice starts a one-day streak', () {
      final result = StreakCalculator.record(
        const ProgressModel(),
        now: now,
        practice: fiveMinutes,
      );
      expect(result.streakDays, 1);
      expect(result.todaySeconds, fiveMinutes.inSeconds);
      expect(result.lastPracticeDay, '2026-10-24');
    });

    test('practice on the next day extends the streak', () {
      final yesterday = ProgressModel(
        streakDays: 3,
        todaySeconds: 600,
        lastPracticeDay: now.previousDayKey,
      );
      final result = StreakCalculator.record(
        yesterday,
        now: now,
        practice: fiveMinutes,
      );
      expect(result.streakDays, 4);
      expect(result.todaySeconds, fiveMinutes.inSeconds);
    });

    test('second practice on the same day adds time, keeps streak', () {
      final today = ProgressModel(
        streakDays: 2,
        todaySeconds: 120,
        lastPracticeDay: now.dayKey,
      );
      final result = StreakCalculator.record(
        today,
        now: now,
        practice: fiveMinutes,
      );
      expect(result.streakDays, 2);
      expect(result.todaySeconds, 120 + fiveMinutes.inSeconds);
    });

    test('a missed day resets the streak', () {
      const old = ProgressModel(
        streakDays: 9,
        todaySeconds: 300,
        lastPracticeDay: '2026-10-20',
      );
      final result = StreakCalculator.record(
        old,
        now: now,
        practice: fiveMinutes,
      );
      expect(result.streakDays, 1);
    });
  });

  group('StreakCalculator.asOf', () {
    test('keeps values when practiced today', () {
      final stored = ProgressModel(
        streakDays: 5,
        todaySeconds: 420,
        lastPracticeDay: now.dayKey,
      );
      expect(StreakCalculator.asOf(stored, now: now), stored);
    });

    test('shows zero minutes but alive streak after yesterday', () {
      final stored = ProgressModel(
        streakDays: 5,
        todaySeconds: 420,
        lastPracticeDay: now.previousDayKey,
      );
      final view = StreakCalculator.asOf(stored, now: now);
      expect(view.todaySeconds, 0);
      expect(view.streakDays, 5);
    });

    test('drops a broken streak', () {
      const stored = ProgressModel(
        streakDays: 5,
        todaySeconds: 420,
        lastPracticeDay: '2026-10-01',
      );
      final view = StreakCalculator.asOf(stored, now: now);
      expect(view.streakDays, 0);
      expect(view.todaySeconds, 0);
    });
  });

  test('ProgressModel goal helpers', () {
    const progress = ProgressModel(todaySeconds: 360);
    expect(progress.todayMinutes, 6);
    expect(progress.remainingMinutes, 4);
    expect(progress.goalReached, isFalse);
    expect(progress.goalProgress, closeTo(0.6, 0.001));
  });
}
