import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:speakdaily/product/components/card/glass_card.dart';
import 'package:speakdaily/product/components/progress/goal_ring.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/models/progress_model.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_radius.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class DailyGoalCard extends StatelessWidget {
  const new({required this.progress, super.key});

  final ProgressModel progress;

  @override
  Widget build(BuildContext context) {
    final message = progress.goalReached
        ? LocaleKeys.home_dailyGoalReached.tr()
        : LocaleKeys.home_dailyGoalRemaining.tr(
            args: ['${progress.remainingMinutes}'],
          );
    return GlassCard(
      padding: AppPaddings.allXL,
      borderRadius: AppRadius.allXXL,
      child: Row(
        spacing: AppSizes.xl,
        children: [
          GoalRing(
            progress: progress.goalProgress,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${progress.todayMinutes}',
                  style: context.textTheme.titleLarge,
                ),
                Text(
                  LocaleKeys.home_goalMinutes.tr(
                    args: ['${progress.dailyGoalMinutes}'],
                  ),
                  style: context.textTheme.bodySmall,
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSizes.xxs,
              children: [
                Text(
                  LocaleKeys.home_dailyGoalTitle.tr(),
                  style: context.textTheme.titleMedium,
                ),
                Text(message, style: context.textTheme.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
