import 'package:flutter/material.dart';
import 'package:speakdaily/product/components/progress/goal_ring_painter.dart';
import 'package:speakdaily/product/utils/constants/app_curves.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';

final class GoalRing extends StatelessWidget {
  const new({
    required this.progress,
    super.key,
    this.size = AppSizes.boxM,
    this.stroke = AppSizes.goalRingStroke,
    this.child,
  });

  final double progress;
  final double size;
  final double stroke;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: progress.clamp(0, 1)),
      duration: AppDurations.goalFill,
      curve: AppCurves.standard,
      child: child,
      builder: (context, value, child) => CustomPaint(
        size: Size.square(size),
        painter: GoalRingPainter(progress: value, stroke: stroke),
        child: SizedBox.square(
          dimension: size,
          child: Center(child: child),
        ),
      ),
    );
  }
}
