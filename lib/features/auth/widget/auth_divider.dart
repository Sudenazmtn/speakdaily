import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class AuthDivider extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    const line = Expanded(
      child: Divider(
        color: AppColors.stroke,
        thickness: AppSizes.dividerThickness,
      ),
    );
    return Row(
      spacing: AppSizes.s,
      children: [
        line,
        Text(LocaleKeys.auth_or.tr(), style: context.textTheme.bodySmall),
        line,
      ],
    );
  }
}
