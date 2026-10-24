import 'package:flutter/material.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';

final class AppRadius {
  const new _();

  static const allXXS = BorderRadius.all(Radius.circular(AppSizes.xxs));
  static const allS = BorderRadius.all(Radius.circular(AppSizes.s));
  static const allL = BorderRadius.all(Radius.circular(AppSizes.l));
  static const allXXL = BorderRadius.all(Radius.circular(AppSizes.xxl));
  static const pill = BorderRadius.all(Radius.circular(AppSizes.boxHuge));

  static const sheetTop = BorderRadius.vertical(
    top: Radius.circular(AppSizes.xxl),
  );

  static const bubbleUser = BorderRadius.only(
    topLeft: Radius.circular(AppSizes.l),
    topRight: Radius.circular(AppSizes.l),
    bottomLeft: Radius.circular(AppSizes.l),
    bottomRight: Radius.circular(AppSizes.bubbleTail),
  );

  static const bubbleAssistant = BorderRadius.only(
    topLeft: Radius.circular(AppSizes.l),
    topRight: Radius.circular(AppSizes.l),
    bottomLeft: Radius.circular(AppSizes.bubbleTail),
    bottomRight: Radius.circular(AppSizes.l),
  );
}
