import 'package:flutter/material.dart';
import 'package:speakdaily/product/components/animation/fade_slide_in.dart';
import 'package:speakdaily/product/components/avatar/assistant_avatar.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_gradients.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_radius.dart';
import 'package:speakdaily/product/utils/constants/app_ratios.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/constants/app_symbols.dart';
import 'package:speakdaily/product/utils/constants/app_typography.dart';
import 'package:speakdaily/product/utils/extensions/color_ext.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class ChatBubble extends StatelessWidget {
  const new({
    required this.text,
    required this.isUser,
    super.key,
    this.draft = false,
  });

  final String text;
  final bool isUser;
  final bool draft;

  BoxDecoration get _decoration {
    if (draft) {
      return BoxDecoration(
        color: AppColors.cyan.o12,
        border: Border.all(color: AppColors.cyan.o50),
        borderRadius: AppRadius.bubbleUser,
      );
    }
    if (isUser) {
      return const BoxDecoration(
        gradient: AppGradients.primary,
        borderRadius: AppRadius.bubbleUser,
      );
    }
    return BoxDecoration(
      color: AppColors.surfaceHigh.withValues(
        alpha: AppRatios.bubbleSurfaceAlpha,
      ),
      border: Border.all(color: AppColors.stroke),
      borderRadius: AppRadius.bubbleAssistant,
    );
  }

  @override
  Widget build(BuildContext context) {
    final bubble = Container(
      constraints: BoxConstraints(
        maxWidth: context.width * AppRatios.bubbleMaxWidth,
      ),
      padding: AppPaddings.horizontalM + AppPaddings.verticalS,
      decoration: _decoration,
      child: Text(
        text.isEmpty ? AppSymbols.ellipsis : text,
        style: context.textTheme.bodyMedium?.copyWith(
          color: draft ? AppColors.textSecondary : AppColors.textPrimary,
          fontStyle: draft ? FontStyle.italic : FontStyle.normal,
          height: AppTypography.bubbleLineHeight,
        ),
      ),
    );
    final row = Padding(
      padding: AppPaddings.verticalXXS,
      child: Row(
        mainAxisAlignment: isUser
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        spacing: AppSizes.xs,
        children: [
          if (!isUser) const AssistantAvatar(),
          Flexible(child: bubble),
        ],
      ),
    );
    return draft ? row : FadeSlideIn(offset: AppSizes.s, child: row);
  }
}
