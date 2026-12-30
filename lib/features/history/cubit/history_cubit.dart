import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/history/cubit/history_state.dart';
import 'package:speakdaily/product/init/di/di_manager.dart';
import 'package:speakdaily/product/utils/constants/app_log_tags.dart';
import 'package:speakdaily/product/utils/enums/view_status.dart';
import 'package:speakdaily/product/utils/error/error_message_mapper.dart';

final class HistoryCubit extends Cubit<HistoryState> {
  new() : super(const HistoryState());

  Future<void> load() async {
    emit(state.copyWith(status: ViewStatus.loading, errorMessage: null));
    try {
      final sessions = await DIManager.sessionService.getCompletedSessions();
      if (isClosed) return;
      emit(state.copyWith(status: ViewStatus.success, sessions: sessions));
    } on Object catch (e, st) {
      DIManager.errorReporter.recordError(
        e,
        st,
        reason: AppLogTags.historyLoad,
      );
      if (isClosed) return;
      emit(
        state.copyWith(
          status: ViewStatus.failure,
          errorMessage: ErrorMessageMapper.fromException(e),
        ),
      );
    }
  }
}
