import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:speakdaily/features/conversation/cubit/conversation_cubit.dart';
import 'package:speakdaily/features/conversation/cubit/conversation_state.dart';
import 'package:speakdaily/features/conversation/widget/leave_session_sheet.dart';
import 'package:speakdaily/features/session_report/view/session_report_view.dart';
import 'package:speakdaily/product/init/router/app_routes.dart';

mixin ConversationFlowMixin on StatelessWidget {
  Future<void> onReportReady(
    BuildContext context,
    ConversationState state,
  ) async {
    final route = ModalRoute.of(context);
    Navigator.popUntil(context, (current) => current == route);
    final feedback = state.feedback;
    if (feedback != null) await SessionReportView.show(context, feedback);
    if (context.mounted) _close(context, saved: feedback != null);
  }

  Future<void> confirmLeave(BuildContext context) async {
    final cubit = context.read<ConversationCubit>();
    final choice = await LeaveSessionSheet.show(
      context,
      canFinish: cubit.state.canFinish,
    );
    switch (choice) {
      case LeaveSessionChoice.finish:
        await cubit.finish();
      case LeaveSessionChoice.leave:
        if (context.mounted) _close(context);
      case null:
        return;
    }
  }

  Future<void> goBack(BuildContext context) async {
    if (context.read<ConversationCubit>().state.hasUnsavedProgress) {
      await confirmLeave(context);
    } else {
      _close(context);
    }
  }

  void _close(BuildContext context, {bool saved = false}) =>
      context.canPop() ? context.pop(saved) : const HomeRoute().go(context);
}
