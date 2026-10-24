import 'package:flutter/material.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';

final class AppPaddings {
  const new _();

  static const EdgeInsets zero = EdgeInsets.zero;

  static const allXXS = EdgeInsets.all(AppSizes.xxs);
  static const allXS = EdgeInsets.all(AppSizes.xs);
  static const allS = EdgeInsets.all(AppSizes.s);
  static const allM = EdgeInsets.all(AppSizes.m);
  static const allL = EdgeInsets.all(AppSizes.l);
  static const allXL = EdgeInsets.all(AppSizes.xl);

  static const horizontalXS = EdgeInsets.symmetric(horizontal: AppSizes.xs);
  static const horizontalS = EdgeInsets.symmetric(horizontal: AppSizes.s);
  static const horizontalM = EdgeInsets.symmetric(horizontal: AppSizes.m);
  static const horizontalL = EdgeInsets.symmetric(horizontal: AppSizes.l);
  static const horizontalXL = EdgeInsets.symmetric(horizontal: AppSizes.xl);

  static const verticalXXXS = EdgeInsets.symmetric(vertical: AppSizes.xxxs);
  static const verticalXXS = EdgeInsets.symmetric(vertical: AppSizes.xxs);
  static const verticalXS = EdgeInsets.symmetric(vertical: AppSizes.xs);
  static const verticalS = EdgeInsets.symmetric(vertical: AppSizes.s);
  static const verticalM = EdgeInsets.symmetric(vertical: AppSizes.m);

  static const topXXS = EdgeInsets.only(top: AppSizes.xxs);
  static const topXS = EdgeInsets.only(top: AppSizes.xs);
  static const topM = EdgeInsets.only(top: AppSizes.m);
  static const topL = EdgeInsets.only(top: AppSizes.l);
  static const topXL = EdgeInsets.only(top: AppSizes.xl);

  static const bottomXS = EdgeInsets.only(bottom: AppSizes.xs);
  static const bottomM = EdgeInsets.only(bottom: AppSizes.m);
  static const bottomXXXL = EdgeInsets.only(bottom: AppSizes.xxxl);

  static const leftM = EdgeInsets.only(left: AppSizes.m);
}
