import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:speakdaily/features/conversation/widget/conversation_visual.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class ConversationStatusLabel extends StatelessWidget {
  const new({required this.visual, super.key});

  final ConversationVisual visual;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: AppDurations.medium,
      child: Text(
        visual.labelKey.tr(),
        key: ValueKey(visual),
        style: context.textTheme.titleSmall?.copyWith(color: visual.primary),
      ),
    );
  }
}
