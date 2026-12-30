import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:speakdaily/features/home/cubit/home_state.dart';
import 'package:speakdaily/features/home/mixin/home_navigation_mixin.dart';
import 'package:speakdaily/features/home/widget/daily_goal_card.dart';
import 'package:speakdaily/features/home/widget/demo_banner.dart';
import 'package:speakdaily/features/home/widget/history_shortcut_card.dart';
import 'package:speakdaily/features/home/widget/home_header.dart';
import 'package:speakdaily/features/home/widget/home_section.dart';
import 'package:speakdaily/features/home/widget/scenario_card.dart';
import 'package:speakdaily/product/components/animation/fade_slide_in.dart';
import 'package:speakdaily/product/components/button/app_button.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/models/progress_model.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class HomeContent extends StatelessWidget with HomeNavigationMixin {
  const new({required this.state, super.key});

  final HomeState state;

  @override
  Widget build(BuildContext context) {
    final demoReason = state.demoReason;
    final progress = state.progress ?? const ProgressModel();
    return ListView(
      padding:
          AppPaddings.horizontalXL + AppPaddings.topM + AppPaddings.bottomXXXL,
      children: [
        FadeSlideIn(child: HomeHeader(streakDays: progress.streakDays)),
        if (demoReason != null)
          FadeSlideIn(
            delay: HomeSection.demoBanner.delay,
            child: Padding(
              padding: AppPaddings.topM,
              child: DemoBanner(reason: demoReason),
            ),
          ),
        const SizedBox(height: AppSizes.xl),
        FadeSlideIn(
          delay: HomeSection.goal.delay,
          child: DailyGoalCard(progress: progress),
        ),
        const SizedBox(height: AppSizes.xl),
        FadeSlideIn(
          delay: HomeSection.quickStart.delay,
          child: AppButton(
            label: LocaleKeys.home_quickStart.tr(),
            icon: AppIcons.mic,
            onPressed: () => openScenario(context, state.quickStartScenario),
          ),
        ),
        const SizedBox(height: AppSizes.m),
        FadeSlideIn(
          delay: HomeSection.history.delay,
          child: const HistoryShortcutCard(),
        ),
        const SizedBox(height: AppSizes.xxxl),
        FadeSlideIn(
          delay: HomeSection.scenarios.delay,
          child: Text(
            LocaleKeys.home_scenarios.tr(),
            style: context.textTheme.titleLarge,
          ),
        ),
        for (final (index, scenario) in state.scenarios.indexed)
          FadeSlideIn(
            delay: HomeSection.scenarios.delayOfItem(index),
            child: Padding(
              padding: AppPaddings.topM,
              child: ScenarioCard(
                scenario: scenario,
                onTap: () => openScenario(context, scenario),
              ),
            ),
          ),
      ],
    );
  }
}
