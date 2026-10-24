import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/home/cubit/home_cubit.dart';
import 'package:speakdaily/features/home/cubit/home_state.dart';
import 'package:speakdaily/features/home/widget/daily_goal_card.dart';
import 'package:speakdaily/features/home/widget/demo_banner.dart';
import 'package:speakdaily/features/home/widget/home_header.dart';
import 'package:speakdaily/features/home/widget/scenario_card.dart';
import 'package:speakdaily/product/components/animation/fade_slide_in.dart';
import 'package:speakdaily/product/components/button/app_button.dart';
import 'package:speakdaily/product/init/data/scenario_catalog.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/init/router/app_routes.dart';
import 'package:speakdaily/product/models/progress_model.dart';
import 'package:speakdaily/product/models/scenario_model.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class HomeContent extends StatelessWidget {
  const new({required this.state, super.key});

  final HomeState state;

  static const _bannerStep = 1;
  static const _goalStep = 2;
  static const _quickStartStep = 3;
  static const _scenariosStep = 4;

  Future<void> _openScenario(
    BuildContext context,
    ScenarioModel scenario,
  ) async {
    final cubit = context.read<HomeCubit>();
    final changed = await ConversationRoute(scenario.id).push<bool>(context);
    if (changed ?? false) await cubit.load(refresh: true);
  }

  Duration _stagger(int step) => AppDurations.staggerStep * step;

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
            delay: _stagger(_bannerStep),
            child: Padding(
              padding: AppPaddings.topM,
              child: DemoBanner(reason: demoReason),
            ),
          ),
        const SizedBox(height: AppSizes.xl),
        FadeSlideIn(
          delay: _stagger(_goalStep),
          child: DailyGoalCard(progress: progress),
        ),
        const SizedBox(height: AppSizes.xl),
        FadeSlideIn(
          delay: _stagger(_quickStartStep),
          child: AppButton(
            label: LocaleKeys.home_quickStart.tr(),
            icon: AppIcons.mic,
            onPressed: () => _openScenario(context, ScenarioCatalog.all.first),
          ),
        ),
        const SizedBox(height: AppSizes.xxxl),
        FadeSlideIn(
          delay: _stagger(_scenariosStep),
          child: Text(
            LocaleKeys.home_scenarios.tr(),
            style: context.textTheme.titleLarge,
          ),
        ),
        for (final (index, scenario) in ScenarioCatalog.all.indexed)
          FadeSlideIn(
            delay: _stagger(_scenariosStep + index + 1),
            child: Padding(
              padding: AppPaddings.topM,
              child: ScenarioCard(
                scenario: scenario,
                onTap: () => _openScenario(context, scenario),
              ),
            ),
          ),
      ],
    );
  }
}
