import 'package:flutter/material.dart';
import 'package:speakdaily/product/utils/constants/app_ripple_specs.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';

final class MicRippleRing extends StatelessWidget {
  const new({
    required this.progress,
    required this.size,
    required this.color,
    super.key,
  });

  final double progress;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final scale = 1 + progress * AppRippleSpecs.maxGrowth;
    return Opacity(
      opacity: (1 - progress) * AppRippleSpecs.maxOpacity,
      child: Container(
        width: size * scale,
        height: size * scale,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: color, width: AppSizes.rippleBorder),
        ),
      ),
    );
  }
}
