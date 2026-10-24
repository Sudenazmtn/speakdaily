import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_icon_sizes.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_radius.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/enums/demo_reason.dart';
import 'package:speakdaily/product/utils/extensions/color_ext.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class DemoBanner extends StatelessWidget {
  const new({required this.reason, super.key});

  final DemoReason reason;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.allM,
      decoration: BoxDecoration(
        color: AppColors.amber.o12,
        borderRadius: AppRadius.allS,
        border: Border.all(color: AppColors.amber.o40),
      ),
      child: Row(
        spacing: AppSizes.xs,
        children: [
          const Icon(
            AppIcons.demo,
            color: AppColors.amber,
            size: AppIconSizes.l,
          ),
          Expanded(
            child: Text(
              reason.messageKey.tr(),
              style: context.textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}
