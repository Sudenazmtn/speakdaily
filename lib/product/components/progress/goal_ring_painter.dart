import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:speakdaily/product/utils/constants/app_blurs.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_gradients.dart';
import 'package:speakdaily/product/utils/constants/app_ratios.dart';

final class GoalRingPainter extends CustomPainter {
  const new({required this.progress, required this.stroke});

  final double progress;
  final double stroke;

  static const double _start = -math.pi / 2;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final arcRect = rect.deflate(stroke / 2);
    canvas.drawArc(
      arcRect,
      0,
      2 * math.pi,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..color = AppColors.surfaceHigh,
    );
    if (progress <= 0) return;

    final shader = const SweepGradient(
      colors: AppGradients.goalSweep,
      transform: GradientRotation(_start - AppRatios.goalSweepRotation),
    ).createShader(rect);
    final sweep = 2 * math.pi * progress;
    Paint arcPaint() => Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..shader = shader;

    canvas
      ..drawArc(
        arcRect,
        _start,
        sweep,
        false,
        arcPaint()
          ..maskFilter = const MaskFilter.blur(
            BlurStyle.normal,
            AppBlurs.ringGlow,
          ),
      )
      ..drawArc(arcRect, _start, sweep, false, arcPaint());
  }

  @override
  bool shouldRepaint(GoalRingPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.stroke != stroke;
}
