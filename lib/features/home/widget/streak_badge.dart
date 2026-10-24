import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_gradients.dart';
import 'package:speakdaily/product/utils/constants/app_icon_sizes.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_radius.dart';
import 'package:speakdaily/product/utils/constants/app_ratios.dart';
import 'package:speakdaily/product/utils/constants/app_shadows.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class StreakBadge extends StatelessWidget {
  const new({required this.days, super.key});

  final int days;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.horizontalS + AppPaddings.verticalXS,
      decoration: BoxDecoration(
        gradient: AppGradients.sunset,
        borderRadius: AppRadius.pill,
        boxShadow: AppShadows.glow(
          AppColors.pink,
          strength: AppRatios.glowSoft,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSizes.xxs,
        children: [
          const Icon(
            AppIcons.streak,
            color: AppColors.white,
            size: AppIconSizes.m,
          ),
          Text(
            LocaleKeys.home_streakDays.tr(args: ['$days']),
            style: context.textTheme.labelLarge?.copyWith(
              color: AppColors.white,
            ),
          ),
        ],
      ),
    );
  }
}
