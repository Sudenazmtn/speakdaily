import 'package:flutter/material.dart';

extension AppDateFormat on DateTime {
  String shortDateTime(BuildContext context) {
    final localizations = MaterialLocalizations.of(context);
    final time = localizations.formatTimeOfDay(
      TimeOfDay.fromDateTime(this),
      alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
    );
    return '${localizations.formatShortDate(this)}, $time';
  }
}
