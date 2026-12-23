import 'package:flutter_test/flutter_test.dart';
import 'package:speakdaily/features/conversation/cubit/conversation_cubit.dart';
import 'package:speakdaily/product/init/config/app_runtime.dart';
import 'package:speakdaily/product/init/di/service_locator.dart';
import 'package:speakdaily/product/services/ai/conversation_ai_service.dart';
import 'package:speakdaily/product/services/progress/local_progress_service.dart';
import 'package:speakdaily/product/services/progress/progress_service.dart';
import 'package:speakdaily/product/services/session/local_session_service.dart';
import 'package:speakdaily/product/services/session/session_service.dart';
import 'package:speakdaily/product/services/speech/speech_service.dart';
import 'package:speakdaily/product/utils/enums/conversation_phase.dart';
import 'package:speakdaily/product/utils/enums/demo_reason.dart';
import 'package:speakdaily/product/utils/enums/view_status.dart';
import 'package:speakdaily/product/utils/error/console_error_reporter.dart';
import 'package:speakdaily/product/utils/error/conversation_exception.dart';
import 'package:speakdaily/product/utils/error/error_reporter.dart';

import 'fakes.dart';

void main() {
  late FakeConversationAi ai;
  late FakeSpeechService speech;
  late LocalSessionService sessions;
  late LocalProgressService progress;

  Future<void> register({bool speechAvailable = true}) async {
    await getIt.reset();
    ai = FakeConversationAi();
    speech = FakeSpeechService(available: speechAvailable);
    sessions = LocalSessionService();
    progress = LocalProgressService();
    getIt
      ..registerSingleton<AppRuntime>(
        const AppRuntime.demo(DemoReason.firebaseNotConfigured),
      )
      ..registerSingleton<ErrorReporter>(const ConsoleErrorReporter())
      ..registerSingleton<SpeechService>(speech)
      ..registerSingleton<SessionService>(sessions)
      ..registerSingleton<ProgressService>(progress)
      ..registerFactory<ConversationAiService>(() => ai);
  }

  setUp(register);

  test('start shows the opener and hands the turn to the learner', () async {
    final cubit = ConversationCubit('cafe');
    await cubit.start();

    expect(cubit.state.status, ViewStatus.success);
    expect(cubit.state.turns.single.text, FakeConversationAi.opener);
    expect(cubit.state.phase, ConversationPhase.idle);
    expect(speech.spoken, [FakeConversationAi.opener]);
    await cubit.close();
  });

  test('unknown scenario fails without calling the AI', () async {
    final cubit = ConversationCubit('missing');
    await cubit.start();

    expect(cubit.state.status, ViewStatus.failure);
    expect(cubit.state.errorMessage, isNotNull);
    await cubit.close();
  });

  test('typed turn gets a reply and is persisted', () async {
    final cubit = ConversationCubit('cafe');
    await cubit.start();
    await cubit.submitText('  I would like a latte  ');

    final texts = cubit.state.turns.map((turn) => turn.text).toList();
    expect(texts, [
      FakeConversationAi.opener,
      'I would like a latte',
      FakeConversationAi.reply,
    ]);
    expect(cubit.state.userTurnCount, 1);
    expect(cubit.state.phase, ConversationPhase.idle);
    await Future<void>.delayed(Duration.zero);
    expect(sessions.turnsOf('local_0'), hasLength(3));
    await cubit.close();
  });

  test('final speech result is submitted exactly once', () async {
    final cubit = ConversationCubit('cafe');
    await cubit.start();
    await cubit.onMicPressed();
    expect(cubit.state.phase, ConversationPhase.listening);

    speech
      ..emitResult('Hello', isFinal: false)
      ..emitResult('Hello there', isFinal: true)
      ..emitDone();
    await Future<void>.delayed(Duration.zero);

    expect(ai.sentTurns, ['Hello there']);
    await cubit.close();
  });

  test('speech ending without a final result sends the partial text', () async {
    final cubit = ConversationCubit('cafe');
    await cubit.start();
    await cubit.onMicPressed();

    speech
      ..emitResult('Coffee please', isFinal: false)
      ..emitDone();
    await Future<void>.delayed(Duration.zero);

    expect(ai.sentTurns, ['Coffee please']);
    await cubit.close();
  });

  test('mic without speech recognition shows an error', () async {
    await register(speechAvailable: false);
    final cubit = ConversationCubit('cafe');
    await cubit.start();
    await cubit.onMicPressed();

    expect(cubit.state.phase, ConversationPhase.idle);
    expect(cubit.state.errorMessage, isNotNull);
    await cubit.close();
  });

  test('blocked microphone shows an error and retry listens again', () async {
    final cubit = ConversationCubit('cafe');
    await cubit.start();
    await cubit.onMicPressed();
    speech.emitError(ConversationError.microphoneUnavailable);

    expect(cubit.state.phase, ConversationPhase.idle);
    expect(cubit.state.errorMessage, isNotNull);
    expect(ai.sentTurns, isEmpty);

    await cubit.retry();

    expect(cubit.state.phase, ConversationPhase.listening);
    expect(cubit.state.errorMessage, isNull);
    await cubit.close();
  });

  test('mic works once speech recognition becomes available', () async {
    await register(speechAvailable: false);
    final cubit = ConversationCubit('cafe');
    await cubit.start();
    speech.available = true;
    await cubit.onMicPressed();

    expect(cubit.state.phase, ConversationPhase.listening);
    await cubit.close();
  });

  test('failed turn is kept and can be retried', () async {
    final cubit = ConversationCubit('cafe');
    await cubit.start();
    ai.sendTurnError = Exception('offline');
    await cubit.submitText('Hello');

    expect(cubit.state.errorMessage, isNotNull);
    expect(cubit.state.pendingRetryText, 'Hello');
    expect(cubit.state.userTurnCount, 1);

    ai.sendTurnError = null;
    await cubit.retry();

    expect(cubit.state.errorMessage, isNull);
    expect(cubit.state.userTurnCount, 1);
    expect(cubit.state.turns.last.text, FakeConversationAi.reply);
    await cubit.close();
  });

  test('finish builds the report and records progress', () async {
    final cubit = ConversationCubit('cafe');
    await cubit.start();
    await cubit.submitText('Hello');
    await cubit.finish();

    expect(cubit.state.reportStatus, ViewStatus.success);
    expect(cubit.state.feedback, FakeConversationAi.feedback);
    expect(cubit.state.saveStatus, ViewStatus.success);
    expect((await progress.getProgress()).streakDays, 1);
    await cubit.close();
  });

  test('finish without learner turns skips the report', () async {
    final cubit = ConversationCubit('cafe');
    await cubit.start();
    await cubit.finish();

    expect(cubit.state.reportStatus, ViewStatus.success);
    expect(cubit.state.feedback, isNull);
    await cubit.close();
  });

  test('close stops listening and speaking', () async {
    final cubit = ConversationCubit('cafe');
    await cubit.start();
    final before = speech.stopAllCount;
    await cubit.close();

    expect(speech.stopAllCount, greaterThan(before));
  });
}
