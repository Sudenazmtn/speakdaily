import 'package:flutter/material.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_icon_sizes.dart';
import 'package:speakdaily/product/utils/constants/app_radius.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/extensions/color_ext.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class WelcomeFeatureRow extends StatelessWidget {
  const new({
    required this.icon,
    required this.text,
    required this.color,
    super.key,
  });

  final IconData icon;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSizes.s,
      children: [
        Container(
          width: AppSizes.xxxl,
          height: AppSizes.xxxl,
          decoration: BoxDecoration(
            color: color.o20,
            borderRadius: AppRadius.allS,
          ),
          child: Icon(icon, color: color, size: AppIconSizes.m),
        ),
        Expanded(
          child: Text(
            text,
            style: context.textTheme.bodyMedium?.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }
}
