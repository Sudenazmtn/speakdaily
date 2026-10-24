import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_orb_specs.dart';

final class AiOrbPainter extends CustomPainter {
  const new({
    required this.t,
    required this.energy,
    required this.orbit,
    required this.primary,
    required this.secondary,
    required this.radius,
  });

  final double t;
  final double energy;
  final double orbit;
  final Color primary;
  final Color secondary;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final r =
        radius *
        (AppOrbSpecs.radiusBase + energy * AppOrbSpecs.radiusEnergyGain);
    _paintHalo(canvas, center, r);
    _paintBody(canvas, center, r);
    _paintHighlight(canvas, center, r);
    if (orbit > AppOrbSpecs.orbitVisibleThreshold) {
      _paintOrbit(canvas, center, r);
    }
  }

  void _paintHalo(Canvas canvas, Offset center, double r) {
    final alpha =
        AppOrbSpecs.haloBaseAlpha + energy * AppOrbSpecs.haloEnergyAlpha;
    canvas.drawCircle(
      center,
      r * (AppOrbSpecs.haloBase + energy * AppOrbSpecs.haloEnergyGain),
      Paint()
        ..shader =
            RadialGradient(
              colors: [
                primary.withValues(alpha: alpha),
                primary.withValues(alpha: 0),
              ],
            ).createShader(
              Rect.fromCircle(
                center: center,
                radius: r * AppOrbSpecs.haloShaderRadius,
              ),
            ),
    );
  }

  void _paintBody(Canvas canvas, Offset center, double r) {
    final primaryWobble =
        AppOrbSpecs.wobblePrimaryBase + energy * AppOrbSpecs.wobblePrimaryGain;
    final secondaryWobble =
        AppOrbSpecs.wobbleSecondaryBase +
        energy * AppOrbSpecs.wobbleSecondaryGain;
    final body = Path();
    for (var i = 0; i <= AppOrbSpecs.wobblePoints; i++) {
      final angle = i / AppOrbSpecs.wobblePoints * 2 * math.pi;
      final wobble =
          1 +
          primaryWobble *
              math.sin(
                angle * AppOrbSpecs.wobblePrimaryLobes +
                    t * AppOrbSpecs.wobblePrimarySpeed,
              ) +
          secondaryWobble *
              math.cos(
                angle * AppOrbSpecs.wobbleSecondaryLobes -
                    t * AppOrbSpecs.wobbleSecondarySpeed,
              );
      final point =
          center + Offset(math.cos(angle), math.sin(angle)) * r * wobble;
      i == 0
          ? body.moveTo(point.dx, point.dy)
          : body.lineTo(point.dx, point.dy);
    }
    canvas.drawPath(
      body..close(),
      Paint()
        ..shader = SweepGradient(
          colors: [primary, secondary, primary],
          transform: GradientRotation(t),
        ).createShader(Rect.fromCircle(center: center, radius: r)),
    );
  }

  void _paintHighlight(Canvas canvas, Offset center, double r) {
    final focus =
        center +
        const Offset(
              AppOrbSpecs.highlightOffsetX,
              AppOrbSpecs.highlightOffsetY,
            ) *
            r;
    final highlightRadius = r * AppOrbSpecs.highlightRadius;
    canvas.drawCircle(
      focus,
      highlightRadius,
      Paint()
        ..shader = RadialGradient(
          colors: [
            AppColors.white.withValues(alpha: AppOrbSpecs.highlightAlpha),
            AppColors.white.withValues(alpha: 0),
          ],
        ).createShader(Rect.fromCircle(center: focus, radius: highlightRadius)),
    );
  }

  void _paintOrbit(Canvas canvas, Offset center, double r) {
    final ringRadius = r * AppOrbSpecs.orbitRadius;
    final ringRect = Rect.fromCircle(center: center, radius: ringRadius);
    final start = t * AppOrbSpecs.orbitSpeed;
    canvas
      ..drawArc(
        ringRect,
        start,
        AppOrbSpecs.orbitSweep,
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = AppOrbSpecs.orbitStroke
          ..strokeCap = StrokeCap.round
          ..shader = SweepGradient(
            colors: [
              secondary.withValues(alpha: 0),
              secondary.withValues(alpha: orbit),
            ],
            transform: GradientRotation(start),
          ).createShader(ringRect),
      )
      ..drawCircle(
        center +
            Offset(
                  math.cos(start + AppOrbSpecs.orbitSweep),
                  math.sin(start + AppOrbSpecs.orbitSweep),
                ) *
                ringRadius,
        AppOrbSpecs.orbitDotRadius,
        Paint()..color = AppColors.white.withValues(alpha: orbit),
      );
  }

  @override
  bool shouldRepaint(AiOrbPainter oldDelegate) =>
      oldDelegate.t != t ||
      oldDelegate.energy != energy ||
      oldDelegate.orbit != orbit ||
      oldDelegate.primary != primary ||
      oldDelegate.secondary != secondary;
}
