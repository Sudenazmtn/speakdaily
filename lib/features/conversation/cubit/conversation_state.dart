import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:speakdaily/product/models/chat_turn_model.dart';
import 'package:speakdaily/product/models/scenario_model.dart';
import 'package:speakdaily/product/models/session_feedback_model.dart';
import 'package:speakdaily/product/utils/constants/app_constants.dart';
import 'package:speakdaily/product/utils/enums/conversation_phase.dart';
import 'package:speakdaily/product/utils/enums/view_status.dart';

part 'conversation_state.freezed.dart';

@freezed
abstract class ConversationState with _$ConversationState {
  const factory({
    @Default(ViewStatus.initial) ViewStatus status,
    @Default(ConversationPhase.idle) ConversationPhase phase,
    @Default(ViewStatus.initial) ViewStatus reportStatus,
    @Default(ViewStatus.initial) ViewStatus saveStatus,
    @Default(<ChatTurnModel>[]) List<ChatTurnModel> turns,
    @Default('') String partialTranscript,
    ScenarioModel? scenario,
    SessionFeedbackModel? feedback,
    String? pendingRetryText,
    String? errorMessage,
  }) = _ConversationState;

  const new _();

  int get userTurnCount => turns.where((turn) => turn.isUser).length;

  bool get turnLimitReached =>
      userTurnCount >= AppConstants.maxUserTurnsPerSession;

  bool get canFinish =>
      status.isSuccess &&
      userTurnCount > 0 &&
      !reportStatus.isLoading &&
      !reportStatus.isSuccess;

  bool get hasUnsavedProgress => userTurnCount > 0 && !reportStatus.isSuccess;

  bool get acceptsInput =>
      status.isSuccess &&
      reportStatus.isInitial &&
      (phase.isIdle || phase.isSpeaking);
}
