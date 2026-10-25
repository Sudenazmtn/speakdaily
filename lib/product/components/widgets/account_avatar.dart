import 'package:flutter/material.dart';
import 'package:speakdaily/product/models/app_user_model.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_gradients.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_ratios.dart';
import 'package:speakdaily/product/utils/constants/app_shadows.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class AccountAvatar extends StatelessWidget {
  const new({
    required this.user,
    super.key,
    this.size = AppSizes.boxXXS,
  });

  final AppUserModel? user;
  final double size;

  @override
  Widget build(BuildContext context) {
    final initial = user?.isGuest ?? true ? '' : user?.initial ?? '';
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: AppGradients.primary,
        boxShadow: AppShadows.glow(
          AppColors.violet,
          strength: AppRatios.glowSoft,
        ),
      ),
      alignment: Alignment.center,
      child: initial.isEmpty
          ? Icon(AppIcons.person, color: AppColors.white, size: size / 2)
          : Text(
              initial,
              style: context.textTheme.titleMedium?.copyWith(
                color: AppColors.white,
              ),
            ),
    );
  }
}
