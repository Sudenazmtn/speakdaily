import 'package:flutter/material.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_gradients.dart';
import 'package:speakdaily/product/utils/constants/app_icon_sizes.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_ratios.dart';
import 'package:speakdaily/product/utils/constants/app_shadows.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';

final class AssistantAvatar extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSizes.assistantAvatar,
      height: AppSizes.assistantAvatar,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: AppGradients.warm,
        boxShadow: AppShadows.glow(
          AppColors.pink,
          strength: AppRatios.glowSoft,
        ),
      ),
      child: const Icon(
        AppIcons.sparkle,
        size: AppIconSizes.s,
        color: AppColors.white,
      ),
    );
  }
}
