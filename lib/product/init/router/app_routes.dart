import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:speakdaily/features/conversation/view/conversation_view.dart';
import 'package:speakdaily/features/home/view/home_view.dart';
import 'package:speakdaily/product/init/router/app_page.dart';

part 'app_routes.g.dart';

@TypedGoRoute<HomeRoute>(path: HomeRoute.path)
final class HomeRoute extends GoRouteData with $HomeRoute {
  const new();
  static const String path = '/';
  @override
  AppPage buildPage(BuildContext context, GoRouterState state) {
    return AppPage(child: const HomeView());
  }
}

@TypedGoRoute<ConversationRoute>(path: ConversationRoute.path)
final class ConversationRoute extends GoRouteData with $ConversationRoute {
  const new(this.scenarioId);
  final String scenarioId;
  static const String path = '/conversation/:scenarioId';
  @override
  AppPage buildPage(BuildContext context, GoRouterState state) {
    return AppPage(child: ConversationView(scenarioId: scenarioId));
  }
}
