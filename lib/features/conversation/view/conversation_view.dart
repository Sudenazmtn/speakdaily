import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/conversation/cubit/conversation_cubit.dart';
import 'package:speakdaily/features/conversation/cubit/conversation_state.dart';
import 'package:speakdaily/features/conversation/mixin/conversation_flow_mixin.dart';
import 'package:speakdaily/features/conversation/widget/conversation_layout.dart';
import 'package:speakdaily/features/conversation/widget/conversation_visual.dart';
import 'package:speakdaily/product/components/background/aurora_background.dart';
import 'package:speakdaily/product/components/feedback/app_snack_bar.dart';
import 'package:speakdaily/product/components/feedback/error_retry.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';

final class ConversationView extends StatelessWidget {
  const new({required this.scenarioId, super.key});

  final String scenarioId;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => ConversationCubit(scenarioId)..start().ignore(),
    child: const _ConversationBody(),
  );
}

final class _ConversationBody extends StatelessWidget
    with ConversationFlowMixin {
  const new();

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<ConversationCubit, ConversationState>(
          listenWhen: (previous, current) =>
              previous.reportStatus != current.reportStatus &&
              current.reportStatus.isSuccess,
          listener: onReportReady,
        ),
        BlocListener<ConversationCubit, ConversationState>(
          listenWhen: (previous, current) =>
              previous.saveStatus != current.saveStatus &&
              current.saveStatus.isFailure,
          listener: (_, _) =>
              AppSnackBar.error(LocaleKeys.errors_sessionSaveFailed.tr()),
        ),
      ],
      child: BlocBuilder<ConversationCubit, ConversationState>(
        builder: (context, state) => PopScope(
          canPop: !state.hasUnsavedProgress,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) confirmLeave(context).ignore();
          },
          child: Scaffold(
            body: AuroraBackground(
              accent: ConversationVisual.of(state).primary,
              child: SafeArea(
                child: state.status.isFailure
                    ? ErrorRetry(
                        message:
                            state.errorMessage ??
                            LocaleKeys.errors_unknown.tr(),
                        onRetry: context.read<ConversationCubit>().retry,
                      )
                    : ConversationLayout(state: state),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
