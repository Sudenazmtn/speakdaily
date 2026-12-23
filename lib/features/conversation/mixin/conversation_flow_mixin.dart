import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:speakdaily/features/conversation/cubit/conversation_cubit.dart';
import 'package:speakdaily/features/conversation/cubit/conversation_state.dart';
import 'package:speakdaily/features/conversation/widget/leave_session_sheet.dart';
import 'package:speakdaily/features/session_report/view/session_report_view.dart';

mixin ConversationFlowMixin on StatelessWidget {
  Future<void> onReportReady(
    BuildContext context,
    ConversationState state,
  ) async {
    final route = ModalRoute.of(context);
    Navigator.popUntil(context, (current) => current == route);
    final feedback = state.feedback;
    if (feedback != null) await SessionReportView.show(context, feedback);
    if (context.mounted) context.pop(feedback != null);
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
        if (context.mounted) context.pop(false);
      case null:
        return;
    }
  }
}
