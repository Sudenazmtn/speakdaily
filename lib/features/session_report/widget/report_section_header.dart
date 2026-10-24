import 'package:flutter/material.dart';
import 'package:speakdaily/product/utils/constants/app_icon_sizes.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class ReportSectionHeader extends StatelessWidget {
  const new({
    required this.title,
    required this.icon,
    required this.color,
    super.key,
  });

  final String title;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPaddings.topXL + AppPaddings.bottomXS,
      child: Row(
        spacing: AppSizes.xs,
        children: [
          Icon(icon, color: color, size: AppIconSizes.l),
          Text(title, style: context.textTheme.titleMedium),
        ],
      ),
    );
  }
}
