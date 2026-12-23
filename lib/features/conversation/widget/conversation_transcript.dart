import 'package:flutter/material.dart';
import 'package:speakdaily/product/components/chat/chat_bubble.dart';
import 'package:speakdaily/product/models/chat_turn_model.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_curves.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_ratios.dart';

final class ConversationTranscript extends StatefulWidget {
  const new({
    required this.turns,
    required this.partialTranscript,
    super.key,
  });

  final List<ChatTurnModel> turns;
  final String partialTranscript;

  @override
  State<ConversationTranscript> createState() => _ConversationTranscriptState();
}

final class _ConversationTranscriptState extends State<ConversationTranscript> {
  final ScrollController _scroll = ScrollController();

  int get _itemCount =>
      widget.turns.length + (widget.partialTranscript.isEmpty ? 0 : 1);

  @override
  void didUpdateWidget(ConversationTranscript oldWidget) {
    super.didUpdateWidget(oldWidget);
    final oldCount =
        oldWidget.turns.length + (oldWidget.partialTranscript.isEmpty ? 0 : 1);
    if (oldCount != _itemCount) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToEnd());
    }
  }

  void _scrollToEnd() {
    if (!_scroll.hasClients) return;
    _scroll
        .animateTo(
          _scroll.position.maxScrollExtent,
          duration: AppDurations.medium,
          curve: AppCurves.standard,
        )
        .ignore();
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (rect) => const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [AppColors.transparent, AppColors.white],
        stops: [0, AppRatios.transcriptFadeStop],
      ).createShader(rect),
      blendMode: BlendMode.dstIn,
      child: ListView.builder(
        controller: _scroll,
        padding: AppPaddings.horizontalM + AppPaddings.topM,
        itemCount: _itemCount,
        itemBuilder: (context, index) {
          if (index == widget.turns.length) {
            return ChatBubble(
              text: widget.partialTranscript,
              isUser: true,
              draft: true,
            );
          }
          final turn = widget.turns[index];
          return ChatBubble(
            key: ObjectKey(turn),
            text: turn.text,
            isUser: turn.isUser,
          );
        },
      ),
    );
  }
}
