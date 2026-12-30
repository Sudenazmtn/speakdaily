import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:speakdaily/product/components/card/glass_card.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/init/router/app_routes.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class HistoryShortcutCard extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: () => const HistoryRoute().push<void>(context),
      child: Row(
        spacing: AppSizes.m,
        children: [
          const Icon(AppIcons.history, color: AppColors.cyan),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSizes.xxxs,
              children: [
                Text(
                  LocaleKeys.history_title.tr(),
                  style: context.textTheme.titleMedium,
                ),
                Text(
                  LocaleKeys.history_subtitle.tr(),
                  style: context.textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const Icon(AppIcons.chevronRight, color: AppColors.textMuted),
        ],
      ),
    );
  }
}
