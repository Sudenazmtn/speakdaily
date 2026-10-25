import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';
import 'package:speakdaily/product/utils/constants/app_gradients.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_ratios.dart';
import 'package:speakdaily/product/utils/constants/app_shadows.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';

final class WelcomeHero extends StatefulWidget {
  const new({super.key});

  @override
  State<WelcomeHero> createState() => _WelcomeHeroState();
}

final class _WelcomeHeroState extends State<WelcomeHero>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: AppDurations.heroPulse,
  )..repeat();

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _pulse,
        builder: (context, child) {
          final wave = (1 + math.sin(_pulse.value * 2 * math.pi)) / 2;
          return Transform.scale(
            scale: 1 + wave * AppRatios.micLevelGain,
            child: Container(
              width: AppSizes.boxM,
              height: AppSizes.boxM,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: AppGradients.primary,
                boxShadow: AppShadows.glow(
                  AppColors.violet,
                  strength: AppRatios.glowMedium + wave * AppRatios.glowSoft,
                ),
              ),
              child: child,
            ),
          );
        },
        child: const Icon(
          AppIcons.mic,
          color: AppColors.white,
          size: AppSizes.xxxl + AppSizes.m,
        ),
      ),
    );
  }
}
