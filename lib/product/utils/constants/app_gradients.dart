import 'package:flutter/material.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';

final class AppGradients {
  const new _();

  static const primary = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.violet, AppColors.blue],
  );

  static const listening = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.cyan, AppColors.blue],
  );

  static const warm = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.pink, AppColors.violet],
  );

  static const sunset = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.amber, AppColors.pink],
  );

  static const background = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      AppColors.backgroundTop,
      AppColors.background,
      AppColors.backgroundDeep,
    ],
    stops: [0, 0.45, 1],
  );

  static const List<Color> goalSweep = [
    AppColors.cyan,
    AppColors.blue,
    AppColors.violet,
    AppColors.pink,
  ];
}
