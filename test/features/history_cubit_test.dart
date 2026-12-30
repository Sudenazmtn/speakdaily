import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:speakdaily/features/history/cubit/history_cubit.dart';
import 'package:speakdaily/product/init/data/scenario_catalog.dart';
import 'package:speakdaily/product/init/di/service_locator.dart';
import 'package:speakdaily/product/models/chat_turn_model.dart';
import 'package:speakdaily/product/services/session/local_session_service.dart';
import 'package:speakdaily/product/services/session/session_service.dart';
import 'package:speakdaily/product/utils/enums/turn_role.dart';
import 'package:speakdaily/product/utils/enums/view_status.dart';
import 'package:speakdaily/product/utils/error/console_error_reporter.dart';
import 'package:speakdaily/product/utils/error/error_reporter.dart';

import 'fakes.dart';

void main() {
  Future<void> register(SessionService sessions) async {
    await getIt.reset();
    getIt
      ..registerSingleton<ErrorReporter>(const ConsoleErrorReporter())
      ..registerSingleton<SessionService>(sessions);
  }

  test('lists only completed sessions, newest first', () async {
    final sessions = LocalSessionService();
    await register(sessions);
    for (final id in ['first', 'second', 'unfinished']) {
      await sessions.createSession(id, ScenarioCatalog.all.first);
      await sessions.addTurn(id, ChatTurnModel.now(TurnRole.assistant, 'Hi'));
      await sessions.addTurn(id, ChatTurnModel.now(TurnRole.user, 'Hello'));
    }
    for (final id in ['first', 'second']) {
      await sessions.completeSession(
        id,
        feedback: FakeConversationAi.feedback,
        duration: const Duration(minutes: 3),
      );
    }
    final cubit = HistoryCubit();
    await cubit.load();

    expect(cubit.state.status, ViewStatus.success);
    expect(cubit.state.sessions.map((session) => session.id), [
      'second',
      'first',
    ]);
    expect(cubit.state.sessions.first.turnCount, 1);
    expect(cubit.state.sessions.first.minutes, 3);
    expect(cubit.state.sessions.first.feedback, FakeConversationAi.feedback);
    await cubit.close();
  });

  test('a failed load shows an error and can be retried', () async {
    final sessions = FakeSessionHistory(error: TimeoutException('slow'));
    await register(sessions);
    final cubit = HistoryCubit();
    await cubit.load();

    expect(cubit.state.status, ViewStatus.failure);
    expect(cubit.state.errorMessage, isNotNull);

    sessions.error = null;
    await cubit.load();

    expect(cubit.state.status, ViewStatus.success);
    expect(cubit.state.errorMessage, isNull);
    expect(cubit.state.sessions, isEmpty);
    await cubit.close();
  });
}
