import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:speakdaily/product/components/animation/fade_slide_in.dart';
import 'package:speakdaily/product/components/card/glass_card.dart';
import 'package:speakdaily/product/components/chat/chat_bubble.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';
import 'package:speakdaily/product/utils/constants/app_icon_sizes.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_radius.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/extensions/color_ext.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class WelcomePreview extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSizes.xxs,
        children: [
          FadeSlideIn(
            delay: AppDurations.medium,
            child: ChatBubble(
              text: LocaleKeys.welcome_previewPartner.tr(),
              isUser: false,
            ),
          ),
          FadeSlideIn(
            delay: AppDurations.medium * 2,
            child: ChatBubble(
              text: LocaleKeys.welcome_previewLearner.tr(),
              isUser: true,
            ),
          ),
          const SizedBox(height: AppSizes.xxs),
          FadeSlideIn(
            delay: AppDurations.medium * 2 + AppDurations.slow,
            child: const _PreviewTip(),
          ),
        ],
      ),
    );
  }
}

final class _PreviewTip extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.allS,
      decoration: BoxDecoration(
        color: AppColors.green.o12,
        borderRadius: AppRadius.allS,
        border: Border.all(color: AppColors.green.o40),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSizes.s,
        children: [
          const Icon(
            AppIcons.tips,
            color: AppColors.green,
            size: AppIconSizes.l,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSizes.xxxs,
              children: [
                Text(
                  LocaleKeys.welcome_previewTipLabel.tr(),
                  style: context.textTheme.bodySmall,
                ),
                Text(
                  LocaleKeys.welcome_previewTip.tr(),
                  style: context.textTheme.titleMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
