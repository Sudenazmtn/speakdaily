import 'package:flutter/material.dart';
import 'package:speakdaily/product/models/scenario_model.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_keys.dart';
import 'package:speakdaily/product/utils/constants/app_radius.dart';
import 'package:speakdaily/product/utils/constants/app_ratios.dart';
import 'package:speakdaily/product/utils/constants/app_shadows.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';

final class ScenarioIcon extends StatelessWidget {
  const new({
    required this.scenario,
    super.key,
    this.size = AppSizes.scenarioIcon,
  });

  final ScenarioModel scenario;
  final double size;

  @override
  Widget build(BuildContext context) {
    final visual = scenario.visual;
    return Hero(
      tag: AppKeys.scenarioHero(scenario.id),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          gradient: visual.gradient,
          borderRadius: AppRadius.allL,
          boxShadow: AppShadows.glow(
            visual.accent,
            strength: AppRatios.glowMedium,
          ),
        ),
        child: Icon(visual.icon, color: AppColors.white, size: size / 2),
      ),
    );
  }
}
