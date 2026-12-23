import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/conversation/cubit/conversation_recorder.dart';
import 'package:speakdaily/features/conversation/cubit/conversation_state.dart';
import 'package:speakdaily/product/init/data/scenario_catalog.dart';
import 'package:speakdaily/product/init/di/di_manager.dart';
import 'package:speakdaily/product/models/chat_turn_model.dart';
import 'package:speakdaily/product/services/ai/conversation_ai_service.dart';
import 'package:speakdaily/product/services/speech/speech_service.dart';
import 'package:speakdaily/product/utils/constants/app_constants.dart';
import 'package:speakdaily/product/utils/constants/app_log_tags.dart';
import 'package:speakdaily/product/utils/enums/conversation_phase.dart';
import 'package:speakdaily/product/utils/enums/turn_role.dart';
import 'package:speakdaily/product/utils/enums/view_status.dart';
import 'package:speakdaily/product/utils/error/conversation_exception.dart';
import 'package:speakdaily/product/utils/error/error_message_mapper.dart';

final class ConversationCubit extends Cubit<ConversationState> {
  new(this._scenarioId)
    : _ai = DIManager.createConversationAi(),
      _speech = DIManager.speechService,
      super(const ConversationState());

  final String _scenarioId;
  final ConversationAiService _ai;
  final SpeechService _speech;
  final ConversationRecorder _recorder = ConversationRecorder();
  bool _resultSubmitted = false;

  ValueListenable<double> get soundLevel => _speech.soundLevel;

  Future<void> start() async {
    final scenario = ScenarioCatalog.byId(_scenarioId);
    if (scenario == null) {
      _emitError(
        ConversationError.scenarioNotFound,
        status: ViewStatus.failure,
      );
      return;
    }
    emit(
      state.copyWith(
        status: ViewStatus.loading,
        scenario: scenario,
        errorMessage: null,
      ),
    );
    await _initializeSpeech();
    _recorder.open(scenario);
    try {
      final opener = await _ai.startScenario(scenario);
      if (isClosed) return;
      emit(state.copyWith(status: ViewStatus.success));
      await _receiveReply(opener);
    } on Object catch (e, st) {
      _fail(e, st, AppLogTags.conversationStart, status: ViewStatus.failure);
    }
  }

  Future<void> onMicPressed() async {
    try {
      switch (state.phase) {
        case ConversationPhase.idle:
          await _startListening();
        case ConversationPhase.listening:
          await _speech.stopListening();
        case ConversationPhase.speaking:
          await _speech.stopSpeaking();
          if (!isClosed) emit(state.copyWith(phase: ConversationPhase.idle));
        case ConversationPhase.thinking:
          return;
      }
    } on Object catch (e, st) {
      _fail(e, st, AppLogTags.conversationOnMicPressed);
    }
  }

  Future<void> submitText(String text) => _submit(text);

  Future<void> retry() async {
    final pending = state.pendingRetryText;
    if (pending != null) {
      emit(
        state.copyWith(
          phase: ConversationPhase.thinking,
          pendingRetryText: null,
          errorMessage: null,
        ),
      );
      await _ask(pending);
    } else if (state.reportStatus.isFailure) {
      await finish();
    } else if (state.status.isFailure) {
      await start();
    } else {
      await onMicPressed();
    }
  }

  void dismissError() => emit(state.copyWith(errorMessage: null));

  Future<void> finish() async {
    if (state.reportStatus.isLoading || state.reportStatus.isSuccess) return;
    await _stopVoice();
    if (state.userTurnCount == 0) {
      emit(state.copyWith(reportStatus: ViewStatus.success, feedback: null));
      return;
    }
    emit(
      state.copyWith(
        reportStatus: ViewStatus.loading,
        phase: ConversationPhase.idle,
        errorMessage: null,
      ),
    );
    try {
      final feedback = await _ai.generateFeedback(state.turns);
      if (isClosed) return;
      emit(
        state.copyWith(reportStatus: ViewStatus.success, feedback: feedback),
      );
    } on Object catch (e, st) {
      _fail(
        e,
        st,
        AppLogTags.conversationFinish,
        reportStatus: ViewStatus.failure,
      );
      return;
    }
    await _saveCompletion();
  }

  Future<void> _initializeSpeech() async {
    try {
      await _speech.initialize();
    } on Object catch (e, st) {
      DIManager.errorReporter.recordError(
        e,
        st,
        reason: AppLogTags.conversationSpeech,
      );
    }
  }

  Future<void> _startListening() async {
    _resultSubmitted = false;
    emit(
      state.copyWith(
        phase: ConversationPhase.listening,
        partialTranscript: '',
        errorMessage: null,
      ),
    );
    await _speech.listen(
      onResult: _onSpeechResult,
      onDone: _onSpeechDone,
      onError: _onSpeechError,
    );
  }

  void _onSpeechResult(String text, {required bool isFinal}) {
    if (isClosed || !state.phase.isListening || _resultSubmitted) return;
    emit(state.copyWith(partialTranscript: text));
    if (!isFinal) return;
    _resultSubmitted = true;
    _submit(text).ignore();
  }

  void _onSpeechDone() {
    if (isClosed || !state.phase.isListening || _resultSubmitted) return;
    _resultSubmitted = true;
    _submit(state.partialTranscript).ignore();
  }

  void _onSpeechError(ConversationError error) {
    if (isClosed || !state.phase.isListening || _resultSubmitted) return;
    _resultSubmitted = true;
    _emitError(error);
  }

  Future<void> _submit(String raw) async {
    final text = raw.trim();
    if (text.isEmpty) {
      emit(
        state.copyWith(phase: ConversationPhase.idle, partialTranscript: ''),
      );
      return;
    }
    if (state.phase.isThinking || !state.reportStatus.isInitial) return;
    if (state.turnLimitReached) {
      await finish();
      return;
    }
    await _stopVoice();
    final clipped = text.length > AppConstants.maxUserTextLength
        ? text.substring(0, AppConstants.maxUserTextLength)
        : text;
    final turn = ChatTurnModel(
      role: TurnRole.user,
      text: clipped,
      createdAt: DateTime.now(),
    );
    emit(
      state.copyWith(
        turns: [...state.turns, turn],
        phase: ConversationPhase.thinking,
        partialTranscript: '',
        pendingRetryText: null,
        errorMessage: null,
      ),
    );
    _recorder.addTurn(turn);
    await _ask(clipped);
  }

  Future<void> _ask(String text) async {
    try {
      final reply = await _ai.sendTurn(text);
      if (isClosed) return;
      await _receiveReply(reply);
    } on Object catch (e, st) {
      _fail(e, st, AppLogTags.conversationSendTurn, pendingRetryText: text);
    }
  }

  Future<void> _receiveReply(String reply) async {
    final turn = ChatTurnModel(
      role: TurnRole.assistant,
      text: reply,
      createdAt: DateTime.now(),
    );
    emit(
      state.copyWith(
        turns: [...state.turns, turn],
        phase: ConversationPhase.speaking,
      ),
    );
    _recorder.addTurn(turn);
    try {
      await _speech.speak(reply);
    } on Object catch (e, st) {
      DIManager.errorReporter.recordError(
        e,
        st,
        reason: AppLogTags.conversationSpeak,
      );
    }
    if (isClosed || !state.phase.isSpeaking) return;
    emit(state.copyWith(phase: ConversationPhase.idle));
  }

  Future<void> _saveCompletion() async {
    final feedback = state.feedback;
    if (feedback == null) return;
    emit(state.copyWith(saveStatus: ViewStatus.loading));
    try {
      await _recorder.complete(feedback);
      if (isClosed) return;
      emit(state.copyWith(saveStatus: ViewStatus.success));
    } on Object catch (e, st) {
      DIManager.errorReporter.recordError(
        e,
        st,
        reason: AppLogTags.conversationSave,
      );
      if (isClosed) return;
      emit(state.copyWith(saveStatus: ViewStatus.failure));
    }
  }

  Future<void> _stopVoice() async {
    try {
      await _speech.stopAll();
    } on Object catch (e, st) {
      DIManager.errorReporter.recordError(
        e,
        st,
        reason: AppLogTags.conversationStop,
      );
    }
  }

  void _emitError(ConversationError error, {ViewStatus? status}) => emit(
    state.copyWith(
      status: status ?? state.status,
      phase: ConversationPhase.idle,
      partialTranscript: '',
      errorMessage: ErrorMessageMapper.fromException(
        ConversationException(error),
      ),
    ),
  );

  void _fail(
    Object error,
    StackTrace stackTrace,
    String reason, {
    ViewStatus? status,
    ViewStatus? reportStatus,
    String? pendingRetryText,
  }) {
    DIManager.errorReporter.recordError(error, stackTrace, reason: reason);
    if (isClosed) return;
    emit(
      state.copyWith(
        status: status ?? state.status,
        reportStatus: reportStatus ?? state.reportStatus,
        phase: ConversationPhase.idle,
        pendingRetryText: pendingRetryText,
        errorMessage: ErrorMessageMapper.fromException(error),
      ),
    );
  }

  @override
  Future<void> close() async {
    await _stopVoice();
    await super.close();
  }
}
