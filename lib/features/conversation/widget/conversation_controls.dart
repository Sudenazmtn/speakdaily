import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/conversation/cubit/conversation_cubit.dart';
import 'package:speakdaily/features/conversation/cubit/conversation_state.dart';
import 'package:speakdaily/features/conversation/widget/conversation_visual.dart';
import 'package:speakdaily/features/conversation/widget/text_reply_bar.dart';
import 'package:speakdaily/features/conversation/widget/voice_controls.dart';
import 'package:speakdaily/features/conversation/widget/voice_waveform.dart';
import 'package:speakdaily/product/utils/constants/app_curves.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';

final class ConversationControls extends StatefulWidget {
  const new({required this.state, super.key});

  final ConversationState state;

  @override
  State<ConversationControls> createState() => _ConversationControlsState();
}

final class _ConversationControlsState extends State<ConversationControls> {
  bool _keyboardMode = false;

  void _setKeyboardMode({required bool enabled}) =>
      setState(() => _keyboardMode = enabled);

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final visual = ConversationVisual.of(state);
    return Padding(
      padding: AppPaddings.horizontalM + AppPaddings.topXS,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          VoiceWaveform(
            visual: visual,
            soundLevel: context.read<ConversationCubit>().soundLevel,
          ),
          AnimatedCrossFade(
            duration: AppDurations.medium,
            sizeCurve: AppCurves.standard,
            crossFadeState: _keyboardMode
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            firstChild: VoiceControls(
              visual: visual,
              canFinish: state.canFinish,
              onKeyboard: () => _setKeyboardMode(enabled: true),
            ),
            secondChild: TextReplyBar(
              enabled: state.acceptsInput,
              onVoiceMode: () => _setKeyboardMode(enabled: false),
            ),
          ),
        ],
      ),
    );
  }
}
