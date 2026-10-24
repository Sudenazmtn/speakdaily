import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:speakdaily/features/home/widget/streak_badge.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class HomeHeader extends StatelessWidget {
  const new({required this.streakDays, super.key});

  final int streakDays;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSizes.m,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSizes.xxs,
            children: [
              Text(
                LocaleKeys.home_greeting.tr(),
                style: context.textTheme.bodyLarge?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              Text(
                LocaleKeys.home_title.tr(),
                style: context.textTheme.headlineMedium,
              ),
            ],
          ),
        ),
        StreakBadge(days: streakDays),
      ],
    );
  }
}
