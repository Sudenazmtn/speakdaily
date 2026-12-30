import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class HistoryEmpty extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: AppPaddings.allXL,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSizes.s,
          children: [
            const Icon(
              AppIcons.history,
              color: AppColors.textMuted,
              size: AppSizes.boxXS,
            ),
            Text(
              LocaleKeys.history_emptyTitle.tr(),
              textAlign: TextAlign.center,
              style: context.textTheme.titleMedium,
            ),
            Text(
              LocaleKeys.history_emptyBody.tr(),
              textAlign: TextAlign.center,
              style: context.textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
