extension DayKey on DateTime {
  static const int _twoDigits = 2;

  String get dayKey {
    final month = this.month.toString().padLeft(_twoDigits, '0');
    final day = this.day.toString().padLeft(_twoDigits, '0');
    return '$year-$month-$day';
  }

  String get previousDayKey => subtract(const Duration(days: 1)).dayKey;
}
