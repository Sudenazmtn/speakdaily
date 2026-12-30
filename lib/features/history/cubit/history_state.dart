import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:speakdaily/product/models/session_record_model.dart';
import 'package:speakdaily/product/utils/enums/view_status.dart';

part 'history_state.freezed.dart';

@freezed
abstract class HistoryState with _$HistoryState {
  const factory({
    @Default(ViewStatus.initial) ViewStatus status,
    @Default(<SessionRecordModel>[]) List<SessionRecordModel> sessions,
    String? errorMessage,
  }) = _HistoryState;
}
