import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:speakdaily/product/utils/constants/app_brand_specs.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_gradients.dart';

final class BrandMarkPainter extends CustomPainter {
  const new({required this.wave}) : super(repaint: wave);

  final Animation<double>? wave;

  static final Path _bubble = Path()
    ..moveTo(AppBrandSpecs.bubbleStartX, AppBrandSpecs.bubbleStartY)
    ..arcToPoint(
      const Offset(AppBrandSpecs.bubbleEndX, AppBrandSpecs.bubbleEndY),
      radius: const Radius.circular(AppBrandSpecs.bubbleRadius),
      largeArc: true,
    )
    ..quadraticBezierTo(
      AppBrandSpecs.tailOuterX,
      AppBrandSpecs.tailOuterY,
      AppBrandSpecs.tailX,
      AppBrandSpecs.tailY,
    )
    ..quadraticBezierTo(
      AppBrandSpecs.tailInnerX,
      AppBrandSpecs.tailInnerY,
      AppBrandSpecs.bubbleStartX,
      AppBrandSpecs.bubbleStartY,
    )
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    const grid = Rect.fromLTWH(0, 0, AppBrandSpecs.grid, AppBrandSpecs.grid);
    canvas
      ..save()
      ..scale(size.shortestSide / AppBrandSpecs.grid)
      ..drawPath(
        _bubble,
        Paint()..shader = AppGradients.primary.createShader(grid),
      );
    final bar = Paint()..color = AppColors.white;
    for (var i = 0; i < AppBrandSpecs.barCenters.length; i++) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(
              AppBrandSpecs.barCenters[i],
              AppBrandSpecs.barCenterY,
            ),
            width: AppBrandSpecs.barWidth,
            height: AppBrandSpecs.barHeights[i] * _swing(i),
          ),
          const Radius.circular(AppBrandSpecs.barWidth / 2),
        ),
        bar,
      );
    }
    canvas.restore();
  }

  double _swing(int index) {
    final wave = this.wave;
    if (wave == null) return 1;
    final turn = wave.value * 2 * math.pi;
    final phase = index * AppBrandSpecs.barPhaseStep;
    return 1 +
        AppBrandSpecs.barSwing * (math.sin(turn + phase) - math.sin(phase));
  }

  @override
  bool shouldRepaint(BrandMarkPainter oldDelegate) => oldDelegate.wave != wave;
}
