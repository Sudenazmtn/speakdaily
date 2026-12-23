import 'package:flutter/material.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';

final class AppGoogleLogoSpecs {
  const new _();

  static const strokeRatio = 0.21;
  static const blueStart = 0.0;
  static const blueSweep = 45.0;
  static const greenStart = 45.0;
  static const greenSweep = 105.0;
  static const yellowStart = 150.0;
  static const yellowSweep = 60.0;
  static const redStart = 210.0;
  static const redSweep = 105.0;
  static const degreesPerTurn = 360.0;

  static const List<(Color, double, double)> arcs = [
    (
      AppColors.googleRed,
      redStart,
      redSweep,
    ),
    (
      AppColors.googleYellow,
      yellowStart,
      yellowSweep,
    ),
    (
      AppColors.googleGreen,
      greenStart,
      greenSweep,
    ),
    (
      AppColors.googleBlue,
      blueStart,
      blueSweep,
    ),
  ];
}
