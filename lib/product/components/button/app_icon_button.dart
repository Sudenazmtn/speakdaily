import 'package:flutter/material.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_gradients.dart';
import 'package:speakdaily/product/utils/constants/app_icon_sizes.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';

final class AppIconButton extends StatelessWidget {
  const new({
    required this.icon,
    required this.tooltip,
    required this.onTap,
    super.key,
    this.highlighted = false,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onTap;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    final filled = highlighted && enabled;
    return Tooltip(
      message: tooltip,
      child: Material(
        color: AppColors.transparent,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: Ink(
          width: AppSizes.boxXS,
          height: AppSizes.boxXS,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: filled ? AppGradients.primary : null,
            color: filled ? null : AppColors.surfaceHigh,
            border: Border.all(color: AppColors.stroke),
          ),
          child: InkWell(
            onTap: onTap,
            child: Icon(
              icon,
              size: AppIconSizes.xl,
              color: enabled ? AppColors.textPrimary : AppColors.textMuted,
            ),
          ),
        ),
      ),
    );
  }
}
