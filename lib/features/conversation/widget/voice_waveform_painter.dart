import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:speakdaily/product/utils/constants/app_wave_specs.dart';

final class VoiceWaveformPainter extends CustomPainter {
  const new({
    required this.t,
    required this.amplitude,
    required this.primary,
    required this.secondary,
  });

  final double t;
  final double amplitude;
  final Color primary;
  final Color secondary;

  @override
  void paint(Canvas canvas, Size size) {
    const bars = AppWaveSpecs.barCount;
    final gap = size.width / bars;
    final barWidth = gap * AppWaveSpecs.barWidthRatio;
    final midY = size.height / 2;
    final paint = Paint()
      ..strokeCap = StrokeCap.round
      ..strokeWidth = barWidth
      ..shader = LinearGradient(
        colors: [secondary, primary, secondary],
      ).createShader(Offset.zero & size);

    for (var i = 0; i < bars; i++) {
      final envelope = math
          .pow(
            math.sin(math.pi * (i + 1 / 2) / bars),
            AppWaveSpecs.envelopeExponent,
          )
          .toDouble();
      final wobble =
          AppWaveSpecs.wobbleBase +
          AppWaveSpecs.wobbleGain *
              math.sin(
                t * AppWaveSpecs.wobbleFastSpeed +
                    i * AppWaveSpecs.wobbleFastPhase,
              ) *
              math.cos(
                t * AppWaveSpecs.wobbleSlowSpeed +
                    i * AppWaveSpecs.wobbleSlowPhase,
              );
      final height = math.max(
        barWidth,
        size.height * amplitude * envelope * wobble,
      );
      final x = gap * (i + 1 / 2);
      canvas.drawLine(
        Offset(x, midY - height / 2),
        Offset(x, midY + height / 2),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(VoiceWaveformPainter oldDelegate) =>
      oldDelegate.t != t ||
      oldDelegate.amplitude != amplitude ||
      oldDelegate.primary != primary ||
      oldDelegate.secondary != secondary;
}
