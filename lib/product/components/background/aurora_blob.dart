import 'package:flutter/material.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';

final class AuroraBlob extends StatelessWidget {
  const new({
    required this.alignment,
    required this.color,
    required this.size,
    required this.alpha,
    super.key,
  });

  final Alignment alignment;
  final Color color;
  final double size;
  final double alpha;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: AnimatedContainer(
        duration: AppDurations.blobMorph,
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              color.withValues(alpha: alpha),
              color.withValues(alpha: 0),
            ],
          ),
        ),
      ),
    );
  }
}
