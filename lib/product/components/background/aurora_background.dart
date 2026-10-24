import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:speakdaily/product/components/background/aurora_blob.dart';
import 'package:speakdaily/product/utils/constants/app_aurora_specs.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';
import 'package:speakdaily/product/utils/constants/app_gradients.dart';

final class AuroraBackground extends StatefulWidget {
  const new({required this.child, super.key, this.accent});

  final Widget child;
  final Color? accent;

  @override
  State<AuroraBackground> createState() => _AuroraBackgroundState();
}

final class _AuroraBackgroundState extends State<AuroraBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _drift = AnimationController(
    vsync: this,
    duration: AppDurations.auroraCycle,
  )..repeat();

  @override
  void dispose() {
    _drift.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(gradient: AppGradients.background),
      child: Stack(
        fit: StackFit.expand,
        children: [
          RepaintBoundary(
            child: AnimatedBuilder(
              animation: _drift,
              builder: (context, _) => _Blobs(
                t: _drift.value * 2 * math.pi,
                accent: widget.accent ?? AppColors.blue,
              ),
            ),
          ),
          widget.child,
        ],
      ),
    );
  }
}

final class _Blobs extends StatelessWidget {
  const new({required this.t, required this.accent});

  final double t;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AuroraBlob(
          alignment: Alignment(
            AppAuroraSpecs.violetBaseX +
                AppAuroraSpecs.violetDriftX * math.sin(t),
            AppAuroraSpecs.violetBaseY +
                AppAuroraSpecs.violetDriftY * math.cos(t),
          ),
          color: AppColors.violet,
          size: AppAuroraSpecs.violetSize,
          alpha: AppAuroraSpecs.blobAlpha,
        ),
        AuroraBlob(
          alignment: Alignment(
            AppAuroraSpecs.accentBaseX +
                AppAuroraSpecs.accentDriftX * math.cos(t),
            AppAuroraSpecs.accentBaseY +
                AppAuroraSpecs.accentDriftY * math.sin(t),
          ),
          color: accent,
          size: AppAuroraSpecs.accentSize,
          alpha: AppAuroraSpecs.blobAlpha,
        ),
        AuroraBlob(
          alignment: Alignment(
            AppAuroraSpecs.pinkBaseX +
                AppAuroraSpecs.pinkDriftX *
                    math.sin(t + AppAuroraSpecs.pinkPhase),
            AppAuroraSpecs.pinkBaseY,
          ),
          color: AppColors.pink,
          size: AppAuroraSpecs.pinkSize,
          alpha: AppAuroraSpecs.pinkAlpha,
        ),
      ],
    );
  }
}
