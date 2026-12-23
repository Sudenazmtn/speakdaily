import 'package:speakdaily/product/utils/constants/app_constants.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';

extension DayKey on DateTime {
  String get dayKey {
    final month = this.month.toString().padLeft(
      AppConstants.datePartDigits,
      '0',
    );
    final day = this.day.toString().padLeft(AppConstants.datePartDigits, '0');
    return '$year-$month-$day';
  }

  String get previousDayKey => subtract(AppDurations.day).dayKey;
}
