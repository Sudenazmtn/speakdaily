import 'package:flutter/material.dart';
import 'package:speakdaily/product/utils/constants/app_gradients.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';

enum ScenarioVisual {
  cafe(AppIcons.cafe, AppGradients.warm),
  interview(AppIcons.interview, AppGradients.primary),
  smallTalk(AppIcons.smallTalk, AppGradients.listening),
  travel(AppIcons.travel, AppGradients.sunset);

  new(this.icon, this.gradient);

  final IconData icon;
  final LinearGradient gradient;

  Color get accent => gradient.colors.first;
}
