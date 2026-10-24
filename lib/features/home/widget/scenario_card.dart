import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:speakdaily/product/components/card/glass_card.dart';
import 'package:speakdaily/product/components/widgets/app_chip.dart';
import 'package:speakdaily/product/components/widgets/scenario_icon.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/models/scenario_model.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_ratios.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class ScenarioCard extends StatefulWidget {
  const new({required this.scenario, required this.onTap, super.key});

  final ScenarioModel scenario;
  final VoidCallback onTap;

  @override
  State<ScenarioCard> createState() => _ScenarioCardState();
}

final class _ScenarioCardState extends State<ScenarioCard> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed != value) setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final scenario = widget.scenario;
    return Listener(
      onPointerDown: (_) => _setPressed(true),
      onPointerUp: (_) => _setPressed(false),
      onPointerCancel: (_) => _setPressed(false),
      child: AnimatedScale(
        scale: _pressed ? AppRatios.cardPressedScale : 1,
        duration: AppDurations.fast,
        child: GlassCard(
          onTap: widget.onTap,
          child: Row(
            spacing: AppSizes.m,
            children: [
              ScenarioIcon(scenario: scenario),
              Expanded(child: _ScenarioInfo(scenario: scenario)),
              const Icon(AppIcons.chevronRight, color: AppColors.textMuted),
            ],
          ),
        ),
      ),
    );
  }
}

final class _ScenarioInfo extends StatelessWidget {
  const new({required this.scenario});

  final ScenarioModel scenario;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSizes.xxxs,
      children: [
        Text(scenario.titleKey.tr(), style: context.textTheme.titleMedium),
        Text(scenario.subtitleKey.tr(), style: context.textTheme.bodySmall),
        Padding(
          padding: AppPaddings.topXXS,
          child: Row(
            spacing: AppSizes.xs,
            children: [
              AppChip(label: scenario.level.label),
              AppChip(
                label: LocaleKeys.home_minutes.tr(
                  args: ['${scenario.minutes}'],
                ),
                icon: AppIcons.schedule,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
