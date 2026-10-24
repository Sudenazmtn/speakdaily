import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:speakdaily/product/models/progress_model.dart';
import 'package:speakdaily/product/utils/enums/demo_reason.dart';
import 'package:speakdaily/product/utils/enums/view_status.dart';

part 'home_state.freezed.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory({
    @Default(ViewStatus.initial) ViewStatus status,
    ProgressModel? progress,
    DemoReason? demoReason,
    String? errorMessage,
  }) = _HomeState;
}
