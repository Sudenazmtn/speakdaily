import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:speakdaily/features/auth/cubit/auth_cubit.dart';
import 'package:speakdaily/features/auth/view/forgot_password_view.dart';
import 'package:speakdaily/features/auth/view/login_view.dart';
import 'package:speakdaily/features/auth/view/register_view.dart';
import 'package:speakdaily/features/auth/view/welcome_view.dart';
import 'package:speakdaily/features/conversation/view/conversation_view.dart';
import 'package:speakdaily/features/conversation/widget/leave_session_sheet.dart';
import 'package:speakdaily/features/conversation/widget/text_reply_bar.dart';
import 'package:speakdaily/features/history/view/history_view.dart';
import 'package:speakdaily/features/history/widget/history_card.dart';
import 'package:speakdaily/features/history/widget/history_empty.dart';
import 'package:speakdaily/features/home/view/home_view.dart';
import 'package:speakdaily/features/home/widget/daily_goal_card.dart';
import 'package:speakdaily/features/home/widget/history_shortcut_card.dart';
import 'package:speakdaily/features/home/widget/scenario_card.dart';
import 'package:speakdaily/features/session_report/view/session_report_view.dart';
import 'package:speakdaily/features/splash/view/splash_view.dart';
import 'package:speakdaily/product/components/button/app_button.dart';
import 'package:speakdaily/product/components/chat/chat_bubble.dart';
import 'package:speakdaily/product/components/feedback/error_retry.dart';
import 'package:speakdaily/product/init/config/app_runtime.dart';
import 'package:speakdaily/product/init/data/scenario_catalog.dart';
import 'package:speakdaily/product/init/di/service_locator.dart';
import 'package:speakdaily/product/init/router/app_routes.dart';
import 'package:speakdaily/product/init/theme/app_theme.dart';
import 'package:speakdaily/product/services/ai/conversation_ai_service.dart';
import 'package:speakdaily/product/services/auth/auth_service.dart';
import 'package:speakdaily/product/services/auth/local_auth_service.dart';
import 'package:speakdaily/product/services/progress/local_progress_service.dart';
import 'package:speakdaily/product/services/progress/progress_service.dart';
import 'package:speakdaily/product/services/session/local_session_service.dart';
import 'package:speakdaily/product/services/session/session_service.dart';
import 'package:speakdaily/product/services/speech/speech_service.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/enums/demo_reason.dart';
import 'package:speakdaily/product/utils/error/console_error_reporter.dart';
import 'package:speakdaily/product/utils/error/error_reporter.dart';

import 'fakes.dart';

final class _FileAssetLoader extends AssetLoader {
  const new();

  @override
  Future<Map<String, dynamic>?> load(String path, Locale locale) async =>
      jsonDecode(File('$path/${locale.languageCode}.json').readAsStringSync())
          as Map<String, dynamic>;
}

void main() {
  const phone = Size(375, 812);
  const settle = Duration(seconds: 2);
  const turkish = Locale('tr');
  const loadAttempts = 10;
  const loadStep = Duration(milliseconds: 50);

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  late AuthCubit authCubit;

  setUp(() async {
    await getIt.reset();
    getIt
      ..registerSingleton<AppRuntime>(
        const AppRuntime.demo(DemoReason.firebaseNotConfigured),
      )
      ..registerSingleton<ErrorReporter>(const ConsoleErrorReporter())
      ..registerSingleton<SpeechService>(FakeSpeechService())
      ..registerSingleton<SessionService>(LocalSessionService())
      ..registerSingleton<ProgressService>(LocalProgressService())
      ..registerSingleton<AuthService>(LocalAuthService())
      ..registerFactory<ConversationAiService>(FakeConversationAi.new);
    authCubit = AuthCubit(getIt<AuthService>());
  });

  tearDown(() => authCubit.close());

  Future<void> pumpScreen(WidgetTester tester, Widget screen) async {
    tester.view
      ..physicalSize = phone
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: const [turkish],
        fallbackLocale: turkish,
        startLocale: turkish,
        path: 'assets/locales',
        assetLoader: const _FileAssetLoader(),
        child: BlocProvider.value(
          value: authCubit,
          child: Builder(
            builder: (context) => MaterialApp.router(
              theme: AppTheme.dark,
              locale: context.locale,
              supportedLocales: context.supportedLocales,
              localizationsDelegates: context.localizationDelegates,
              routerConfig: GoRouter(
                routes: [
                  GoRoute(path: '/', builder: (_, _) => screen),
                  $conversationRoute,
                  $historyRoute,
                ],
              ),
            ),
          ),
        ),
      ),
    );
    for (var attempt = 0; attempt < loadAttempts; attempt++) {
      await tester.runAsync(() => Future<void>.delayed(loadStep));
      await tester.pump();
    }
    await tester.pump(settle);
  }

  testWidgets('home renders on a phone without overflow', (tester) async {
    await pumpScreen(tester, const HomeView());

    expect(tester.takeException(), isNull);
    expect(find.byType(DailyGoalCard), findsOneWidget);
    await tester.scrollUntilVisible(
      find.byWidgetPredicate(
        (widget) =>
            widget is ScenarioCard &&
            widget.scenario == ScenarioCatalog.all.last,
      ),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.byType(ScenarioCard), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('conversation renders and accepts a typed turn', (tester) async {
    await pumpScreen(tester, const ConversationView(scenarioId: 'cafe'));

    expect(tester.takeException(), isNull);
    expect(find.text(FakeConversationAi.opener), findsOneWidget);

    await tester.tap(find.byIcon(AppIcons.keyboard));
    await tester.pump(settle);
    expect(find.byType(TextReplyBar), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'A latte, please');
    await tester.tap(find.byIcon(AppIcons.send));
    await tester.pump(settle);

    expect(tester.takeException(), isNull);
    expect(find.byType(ChatBubble), findsNWidgets(3));
    expect(find.text(FakeConversationAi.reply), findsOneWidget);
  });

  Future<void> openConversation(
    WidgetTester tester, {
    required bool withTurn,
  }) async {
    await pumpScreen(tester, const HomeView());
    const ConversationRoute('cafe')
        .push<bool>(
          tester.element(find.byType(DailyGoalCard)),
        )
        .ignore();
    await tester.pump();
    await tester.pump(settle);
    if (!withTurn) return;
    await tester.tap(find.byIcon(AppIcons.keyboard));
    await tester.pump(settle);
    await tester.enterText(find.byType(TextField), 'A latte, please');
    await tester.tap(find.byIcon(AppIcons.send));
    await tester.pump(settle);
  }

  Future<void> tapAndSettle(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    await tester.pump();
    await tester.pump(settle);
    await tester.pump(settle);
  }

  testWidgets('back leaves at once before the learner speaks', (tester) async {
    await openConversation(tester, withTurn: false);
    await tapAndSettle(tester, find.byIcon(AppIcons.back));

    expect(find.byType(LeaveSessionSheet), findsNothing);
    expect(find.byType(ConversationView), findsNothing);
  });

  testWidgets('a conversation that fails to open can be left', (
    tester,
  ) async {
    await getIt.unregister<ConversationAiService>();
    getIt.registerFactory<ConversationAiService>(
      () => FakeConversationAi(startError: TimeoutException('slow')),
    );
    await openConversation(tester, withTurn: false);
    expect(find.byType(ErrorRetry), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tapAndSettle(tester, find.byIcon(AppIcons.back));
    expect(find.byType(ConversationView), findsNothing);
    expect(find.byType(DailyGoalCard), findsOneWidget);
  });

  testWidgets('an unknown scenario opened by link leads back home', (
    tester,
  ) async {
    await pumpScreen(tester, const HomeView());
    const ConversationRoute(
      'missing',
    ).go(tester.element(find.byType(DailyGoalCard)));
    await tester.pump();
    await tester.pump(settle);
    expect(find.byType(ErrorRetry), findsOneWidget);
    expect(find.byType(DailyGoalCard), findsNothing);

    await tapAndSettle(tester, find.byIcon(AppIcons.back));
    expect(find.byType(DailyGoalCard), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('back asks before losing a started conversation', (tester) async {
    await openConversation(tester, withTurn: true);

    await tapAndSettle(tester, find.byIcon(AppIcons.back));
    expect(find.byType(LeaveSessionSheet), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tapAndSettle(tester, find.byType(TextButton).last);
    expect(find.byType(LeaveSessionSheet), findsNothing);
    expect(find.byType(ConversationView), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pump();
    await tester.pump(settle);
    expect(find.byType(LeaveSessionSheet), findsOneWidget);

    await tapAndSettle(tester, find.byType(AppButton).last);
    expect(find.byType(ConversationView), findsNothing);
    expect(find.byType(DailyGoalCard), findsOneWidget);
  });

  testWidgets('finishing from the leave sheet opens the report', (
    tester,
  ) async {
    await openConversation(tester, withTurn: true);
    await tapAndSettle(tester, find.byIcon(AppIcons.back));
    await tapAndSettle(
      tester,
      find
          .descendant(
            of: find.byType(LeaveSessionSheet),
            matching: find.byType(AppButton),
          )
          .first,
    );

    expect(find.byType(LeaveSessionSheet), findsNothing);
    expect(find.byType(SessionReportView), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  Future<void> openHistory(WidgetTester tester) async {
    await pumpScreen(tester, const HomeView());
    await tester.scrollUntilVisible(
      find.byType(HistoryShortcutCard),
      100,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pump(settle);
    await tapAndSettle(tester, find.byType(HistoryShortcutCard));
  }

  testWidgets('history is empty before the first finished conversation', (
    tester,
  ) async {
    await openHistory(tester);

    expect(find.byType(HistoryEmpty), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tapAndSettle(tester, find.byIcon(AppIcons.back));
    expect(find.byType(HistoryView), findsNothing);
    expect(find.byType(HistoryShortcutCard), findsOneWidget);
  });

  testWidgets('history lists repeated scenarios and reopens a report', (
    tester,
  ) async {
    final sessions = getIt<SessionService>();
    for (final id in ['first', 'second']) {
      await sessions.createSession(id, ScenarioCatalog.all.first);
      await sessions.completeSession(
        id,
        feedback: FakeConversationAi.feedback,
        duration: const Duration(minutes: 3),
      );
    }
    await openHistory(tester);

    expect(find.byType(HistoryCard), findsNWidgets(2));
    expect(tester.takeException(), isNull);

    await tapAndSettle(tester, find.byType(HistoryCard).first);
    expect(find.byType(SessionReportView), findsOneWidget);
    expect(find.text(FakeConversationAi.feedback.summary), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('home reloads progress when the signed-in user changes', (
    tester,
  ) async {
    final progress = CountingProgressService();
    await getIt.unregister<ProgressService>();
    getIt.registerSingleton<ProgressService>(progress);
    final auth = getIt<AuthService>();
    await auth.continueAsGuest();
    await pumpScreen(tester, const HomeView());
    final guestLoads = progress.loadCount;

    await auth.signOut();
    await auth.continueWithGoogle();
    await tester.runAsync(() => Future<void>.delayed(loadStep));
    await tester.pump(settle);

    expect(progress.loadCount, greaterThan(guestLoads));
  });

  testWidgets('auth screens render on a phone without overflow', (
    tester,
  ) async {
    for (final screen in const [
      SplashView(),
      WelcomeView(),
      LoginView(),
      RegisterView(),
      ForgotPasswordView(),
    ]) {
      await pumpScreen(tester, screen);
      expect(tester.takeException(), isNull, reason: '${screen.runtimeType}');
    }
  });

  testWidgets('welcome shows a sample correction', (tester) async {
    await pumpScreen(tester, const WelcomeView());
    await tester.pump(settle);
    await tester.pump(settle);

    expect(find.byType(ChatBubble), findsNWidgets(2));
    expect(find.text('Could I get a coffee, please?'), findsOneWidget);
  });

  testWidgets('auth screens opened directly still offer a way back', (
    tester,
  ) async {
    await pumpScreen(tester, const LoginView());

    expect(find.byIcon(AppIcons.back), findsOneWidget);
  });

  testWidgets('register form validates before submitting', (tester) async {
    await pumpScreen(tester, const RegisterView());
    await tester.tap(find.byType(AppButton).first);
    await tester.pump(settle);

    expect(find.text('Adını yaz.'), findsOneWidget);
    expect(authCubit.state.user, isNull);
  });
}
