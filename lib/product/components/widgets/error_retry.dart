import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:speakdaily/product/components/button/app_button.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class ErrorRetry extends StatelessWidget {
  const new({required this.message, required this.onRetry, super.key});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: AppPaddings.allXL,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSizes.m,
          children: [
            const Icon(
              AppIcons.error,
              color: AppColors.red,
              size: AppSizes.xxxl,
            ),
            Text(
              message,
              textAlign: TextAlign.center,
              style: context.textTheme.bodyLarge,
            ),
            AppButton(
              label: LocaleKeys.common_retry.tr(),
              onPressed: onRetry,
            ),
          ],
        ),
      ),
    );
  }
}
