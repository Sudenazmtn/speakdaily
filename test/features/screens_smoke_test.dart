import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:speakdaily/features/conversation/view/conversation_view.dart';
import 'package:speakdaily/features/conversation/widget/chat_bubble.dart';
import 'package:speakdaily/features/conversation/widget/text_reply_bar.dart';
import 'package:speakdaily/features/home/view/home_view.dart';
import 'package:speakdaily/features/home/widget/daily_goal_card.dart';
import 'package:speakdaily/features/home/widget/scenario_card.dart';
import 'package:speakdaily/product/init/config/app_runtime.dart';
import 'package:speakdaily/product/init/di/service_locator.dart';
import 'package:speakdaily/product/init/theme/app_theme.dart';
import 'package:speakdaily/product/services/ai/conversation_ai_service.dart';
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
      ..registerFactory<ConversationAiService>(FakeConversationAi.new);
  });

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
        child: Builder(
          builder: (context) => MaterialApp(
            theme: AppTheme.dark,
            locale: context.locale,
            supportedLocales: context.supportedLocales,
            localizationsDelegates: context.localizationDelegates,
            home: screen,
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
      find.byType(ScenarioCard).last,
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
}
