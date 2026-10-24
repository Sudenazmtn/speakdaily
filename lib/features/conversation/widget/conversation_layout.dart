import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/conversation/cubit/conversation_cubit.dart';
import 'package:speakdaily/features/conversation/cubit/conversation_state.dart';
import 'package:speakdaily/features/conversation/widget/ai_orb.dart';
import 'package:speakdaily/features/conversation/widget/conversation_controls.dart';
import 'package:speakdaily/features/conversation/widget/conversation_error_bar.dart';
import 'package:speakdaily/features/conversation/widget/conversation_status_label.dart';
import 'package:speakdaily/features/conversation/widget/conversation_top_bar.dart';
import 'package:speakdaily/features/conversation/widget/conversation_transcript.dart';
import 'package:speakdaily/features/conversation/widget/conversation_visual.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';

final class ConversationLayout extends StatelessWidget {
  const new({required this.state, super.key});

  final ConversationState state;

  @override
  Widget build(BuildContext context) {
    final visual = ConversationVisual.of(state);
    return Column(
      children: [
        ConversationTopBar(state: state),
        const SizedBox(height: AppSizes.xs),
        AiOrb(
          visual: visual,
          soundLevel: context.read<ConversationCubit>().soundLevel,
        ),
        ConversationStatusLabel(visual: visual),
        Expanded(
          child: ConversationTranscript(
            turns: state.turns,
            partialTranscript: state.partialTranscript,
          ),
        ),
        ConversationErrorBar(
          message: state.status.isFailure ? null : state.errorMessage,
        ),
        ConversationControls(state: state),
      ],
    );
  }
}
