import 'package:flutter/material.dart';
import 'package:speakdaily/product/utils/constants/app_icon_sizes.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_radius.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/extensions/color_ext.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class AuthNotice extends StatelessWidget {
  const new({
    required this.message,
    required this.icon,
    required this.color,
    super.key,
  });

  final String message;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.allS,
      decoration: BoxDecoration(
        color: color.o12,
        borderRadius: AppRadius.allS,
        border: Border.all(color: color.o40),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSizes.xs,
        children: [
          Icon(icon, color: color, size: AppIconSizes.l),
          Expanded(child: Text(message, style: context.textTheme.bodySmall)),
        ],
      ),
    );
  }
}
