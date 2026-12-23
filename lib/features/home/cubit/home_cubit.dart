import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/home/cubit/home_state.dart';
import 'package:speakdaily/product/init/di/di_manager.dart';
import 'package:speakdaily/product/utils/constants/app_log_tags.dart';
import 'package:speakdaily/product/utils/enums/view_status.dart';
import 'package:speakdaily/product/utils/error/error_message_mapper.dart';

final class HomeCubit extends Cubit<HomeState> {
  new() : super(HomeState(demoReason: DIManager.runtime.demoReason));

  Future<void> load({bool refresh = false}) async {
    if (!refresh) {
      emit(state.copyWith(status: ViewStatus.loading, errorMessage: null));
    }
    try {
      final progress = await DIManager.progressService.getProgress();
      if (isClosed) return;
      emit(state.copyWith(status: ViewStatus.success, progress: progress));
    } on Object catch (e, st) {
      DIManager.errorReporter.recordError(e, st, reason: AppLogTags.homeLoad);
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
