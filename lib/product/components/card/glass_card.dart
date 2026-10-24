import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:speakdaily/product/utils/constants/app_blurs.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_radius.dart';
import 'package:speakdaily/product/utils/constants/app_ratios.dart';

final class GlassCard extends StatelessWidget {
  const new({
    required this.child,
    super.key,
    this.padding = AppPaddings.allM,
    this.borderRadius = AppRadius.allL,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final BorderRadius borderRadius;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: AppBlurs.glass,
          sigmaY: AppBlurs.glass,
        ),
        child: Material(
          color: AppColors.surface.withValues(
            alpha: AppRatios.glassSurfaceAlpha,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: borderRadius,
            side: const BorderSide(color: AppColors.stroke),
          ),
          child: InkWell(
            onTap: onTap,
            borderRadius: borderRadius,
            child: Padding(padding: padding, child: child),
          ),
        ),
      ),
    );
  }
}
