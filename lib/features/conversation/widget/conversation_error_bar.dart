import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/conversation/cubit/conversation_cubit.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';
import 'package:speakdaily/product/utils/constants/app_icon_sizes.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_radius.dart';
import 'package:speakdaily/product/utils/extensions/color_ext.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class ConversationErrorBar extends StatelessWidget {
  const new({required this.message, super.key});

  final String? message;

  @override
  Widget build(BuildContext context) {
    final message = this.message;
    return AnimatedSwitcher(
      duration: AppDurations.medium,
      transitionBuilder: (child, animation) =>
          SizeTransition(sizeFactor: animation, child: child),
      child: message == null
          ? const SizedBox(width: double.infinity)
          : Container(
              key: ValueKey(message),
              margin: AppPaddings.horizontalM + AppPaddings.topXS,
              padding: AppPaddings.leftM + AppPaddings.verticalXS,
              decoration: BoxDecoration(
                color: AppColors.red.o12,
                borderRadius: AppRadius.allS,
                border: Border.all(color: AppColors.red.o40),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(message, style: context.textTheme.bodySmall),
                  ),
                  TextButton(
                    onPressed: context.read<ConversationCubit>().retry,
                    child: Text(LocaleKeys.common_retry.tr()),
                  ),
                  IconButton(
                    tooltip: LocaleKeys.common_close.tr(),
                    onPressed: context.read<ConversationCubit>().dismissError,
                    icon: const Icon(AppIcons.close, size: AppIconSizes.m),
                  ),
                ],
              ),
            ),
    );
  }
}
