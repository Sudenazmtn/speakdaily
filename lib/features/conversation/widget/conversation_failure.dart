import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/conversation/cubit/conversation_cubit.dart';
import 'package:speakdaily/features/conversation/cubit/conversation_state.dart';
import 'package:speakdaily/features/conversation/widget/conversation_top_bar.dart';
import 'package:speakdaily/product/components/feedback/error_retry.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';

final class ConversationFailure extends StatelessWidget {
  const new({required this.state, super.key});

  final ConversationState state;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ConversationTopBar(state: state),
        Expanded(
          child: ErrorRetry(
            message: state.errorMessage ?? LocaleKeys.errors_unknown.tr(),
            onRetry: context.read<ConversationCubit>().retry,
          ),
        ),
      ],
    );
  }
}
