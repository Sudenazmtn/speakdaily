import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/conversation/cubit/conversation_cubit.dart';
import 'package:speakdaily/features/conversation/widget/conversation_visual.dart';
import 'package:speakdaily/features/conversation/widget/glow_mic_button.dart';
import 'package:speakdaily/product/components/button/app_icon_button.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';

final class VoiceControls extends StatelessWidget {
  const new({
    required this.visual,
    required this.canFinish,
    required this.onKeyboard,
    super.key,
  });

  final ConversationVisual visual;
  final bool canFinish;
  final VoidCallback onKeyboard;

  String get _micLabelKey => switch (visual) {
    ConversationVisual.listening => LocaleKeys.conversation_micStop,
    ConversationVisual.speaking => LocaleKeys.conversation_micInterrupt,
    _ => LocaleKeys.conversation_micStart,
  };

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ConversationCubit>();
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        AppIconButton(
          icon: AppIcons.keyboard,
          tooltip: LocaleKeys.conversation_typeReply.tr(),
          onTap: onKeyboard,
        ),
        GlowMicButton(
          visual: visual,
          soundLevel: cubit.soundLevel,
          semanticLabel: _micLabelKey.tr(),
          onPressed: cubit.onMicPressed,
        ),
        AppIconButton(
          icon: AppIcons.flag,
          tooltip: LocaleKeys.conversation_endSession.tr(),
          onTap: canFinish ? cubit.finish : null,
        ),
      ],
    );
  }
}
