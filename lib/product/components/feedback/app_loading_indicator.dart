import 'package:flutter/material.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';

final class AppLoadingIndicator extends StatelessWidget {
  const new({super.key, this.color = AppColors.cyan})
    : _size = null,
      _strokeWidth = AppSizes.xxs;

  const new inline({super.key, this.color = AppColors.cyan})
    : _size = AppSizes.xl,
      _strokeWidth = AppSizes.xxxs;

  final Color color;
  final double? _size;
  final double _strokeWidth;

  @override
  Widget build(BuildContext context) {
    final size = _size;
    final indicator = CircularProgressIndicator(
      color: color,
      strokeWidth: _strokeWidth,
    );
    if (size == null) return Center(child: indicator);
    return SizedBox.square(dimension: size, child: indicator);
  }
}
