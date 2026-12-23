import 'package:flutter/foundation.dart';

final class AppKeys {
  const new _();

  static const ValueKey<String> micBusy = ValueKey('mic-busy');

  static String scenarioHero(String scenarioId) => 'scenario-$scenarioId';
}
