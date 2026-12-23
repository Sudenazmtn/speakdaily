import 'dart:math' as math;

import 'package:speakdaily/product/utils/constants/app_speech_constants.dart';

final class SoundLevelNormalizer {
  double _min = AppSpeechConstants.soundLevelMinSeed;
  double _max = AppSpeechConstants.soundLevelMaxSeed;

  double normalize(double level) {
    _min = math.min(_min, level);
    _max = math.max(_max, level);
    final range = _max - _min;
    if (range <= 0) return 0;
    return ((level - _min) / range).clamp(0, 1).toDouble();
  }
}
