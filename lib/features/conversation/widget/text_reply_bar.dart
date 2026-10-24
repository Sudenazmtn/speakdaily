import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/conversation/cubit/conversation_cubit.dart';
import 'package:speakdaily/product/components/button/app_icon_button.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/utils/constants/app_constants.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';

final class TextReplyBar extends StatefulWidget {
  const new({
    required this.enabled,
    required this.onVoiceMode,
    super.key,
  });

  final bool enabled;
  final VoidCallback onVoiceMode;

  @override
  State<TextReplyBar> createState() => _TextReplyBarState();
}

final class _TextReplyBarState extends State<TextReplyBar> {
  final TextEditingController _input = TextEditingController();

  Future<void> _send() async {
    final text = _input.text;
    if (!widget.enabled || text.trim().isEmpty) return;
    _input.clear();
    await context.read<ConversationCubit>().submitText(text);
  }

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPaddings.verticalM,
      child: Row(
        spacing: AppSizes.xs,
        children: [
          AppIconButton(
            icon: AppIcons.mic,
            tooltip: LocaleKeys.conversation_voiceMode.tr(),
            onTap: widget.onVoiceMode,
          ),
          Expanded(
            child: TextField(
              controller: _input,
              maxLength: AppConstants.maxUserTextLength,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => _send(),
              decoration: InputDecoration(
                hintText: LocaleKeys.conversation_inputHint.tr(),
                counterText: '',
              ),
            ),
          ),
          AppIconButton(
            icon: AppIcons.send,
            tooltip: LocaleKeys.conversation_send.tr(),
            highlighted: true,
            onTap: widget.enabled ? _send : null,
          ),
        ],
      ),
    );
  }
}
