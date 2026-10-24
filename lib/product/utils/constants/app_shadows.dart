import 'package:flutter/material.dart';

abstract final class AppShadows {
  static const double _innerAlpha = 0.45;
  static const double _outerAlpha = 0.25;
  static const double _innerBlur = 24;
  static const double _outerBlur = 48;
  static const double _innerSpread = 1;
  static const double _outerSpread = 4;

  static List<BoxShadow> glow(Color color, {double strength = 1}) => [
    BoxShadow(
      color: color.withValues(alpha: _innerAlpha * strength),
      blurRadius: _innerBlur * strength,
      spreadRadius: _innerSpread,
    ),
    BoxShadow(
      color: color.withValues(alpha: _outerAlpha * strength),
      blurRadius: _outerBlur * strength,
      spreadRadius: _outerSpread,
    ),
  ];
}
