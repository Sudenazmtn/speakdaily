import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_google_logo_specs.dart';

final class GoogleLogoPainter extends CustomPainter {
  const new();

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = size.shortestSide * AppGoogleLogoSpecs.strokeRatio;
    final bounds = (Offset.zero & size).deflate(stroke / 2);
    for (final (color, start, sweep) in AppGoogleLogoSpecs.arcs) {
      canvas.drawArc(
        bounds,
        _radians(start),
        _radians(sweep),
        false,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = stroke,
      );
    }
    canvas.drawRect(
      Rect.fromLTRB(
        size.width / 2,
        (size.height - stroke) / 2,
        size.width,
        (size.height + stroke) / 2,
      ),
      Paint()..color = AppColors.googleBlue,
    );
  }

  double _radians(double degrees) =>
      degrees / AppGoogleLogoSpecs.degreesPerTurn * 2 * math.pi;

  @override
  bool shouldRepaint(GoogleLogoPainter oldDelegate) => false;
}
