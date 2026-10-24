import 'package:flutter/material.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_radius.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class ReportItemCard extends StatelessWidget {
  const new({
    required this.headline,
    required this.highlight,
    super.key,
    this.detail,
    this.strikeHeadline = false,
  });

  final String headline;
  final String highlight;
  final String? detail;
  final bool strikeHeadline;

  @override
  Widget build(BuildContext context) {
    final detail = this.detail;
    final text = context.textTheme;
    return Container(
      width: double.infinity,
      margin: AppPaddings.bottomXS,
      padding: AppPaddings.allS,
      decoration: const BoxDecoration(
        color: AppColors.surfaceHigh,
        borderRadius: AppRadius.allS,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSizes.xxxs,
        children: [
          Text(
            headline,
            style: strikeHeadline
                ? text.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                    decoration: TextDecoration.lineThrough,
                  )
                : text.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          Text(
            highlight,
            style: text.bodyMedium?.copyWith(color: AppColors.green),
          ),
          if (detail != null && detail.isNotEmpty)
            Text(detail, style: text.bodySmall),
        ],
      ),
    );
  }
}
