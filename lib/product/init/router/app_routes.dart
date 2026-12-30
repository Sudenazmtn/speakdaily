import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:speakdaily/features/account/view/account_view.dart';
import 'package:speakdaily/features/auth/view/forgot_password_view.dart';
import 'package:speakdaily/features/auth/view/login_view.dart';
import 'package:speakdaily/features/auth/view/register_view.dart';
import 'package:speakdaily/features/auth/view/welcome_view.dart';
import 'package:speakdaily/features/conversation/view/conversation_view.dart';
import 'package:speakdaily/features/history/view/history_view.dart';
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

@TypedGoRoute<HistoryRoute>(path: HistoryRoute.path)
final class HistoryRoute extends GoRouteData with $HistoryRoute {
  const new();
  static const String path = '/history';
  @override
  AppPage buildPage(BuildContext context, GoRouterState state) {
    return AppPage(child: const HistoryView());
  }
}

@TypedGoRoute<WelcomeRoute>(path: WelcomeRoute.path)
final class WelcomeRoute extends GoRouteData with $WelcomeRoute {
  const new();
  static const String path = '/welcome';
  @override
  AppPage buildPage(BuildContext context, GoRouterState state) {
    return AppPage(child: const WelcomeView());
  }
}

@TypedGoRoute<LoginRoute>(path: LoginRoute.path)
final class LoginRoute extends GoRouteData with $LoginRoute {
  const new();
  static const String path = '/login';
  @override
  AppPage buildPage(BuildContext context, GoRouterState state) {
    return AppPage(child: const LoginView());
  }
}

@TypedGoRoute<RegisterRoute>(path: RegisterRoute.path)
final class RegisterRoute extends GoRouteData with $RegisterRoute {
  const new();
  static const String path = '/register';
  @override
  AppPage buildPage(BuildContext context, GoRouterState state) {
    return AppPage(child: const RegisterView());
  }
}

@TypedGoRoute<ForgotPasswordRoute>(path: ForgotPasswordRoute.path)
final class ForgotPasswordRoute extends GoRouteData with $ForgotPasswordRoute {
  const new();
  static const String path = '/forgot-password';
  @override
  AppPage buildPage(BuildContext context, GoRouterState state) {
    return AppPage(child: const ForgotPasswordView());
  }
}

@TypedGoRoute<AccountRoute>(path: AccountRoute.path)
final class AccountRoute extends GoRouteData with $AccountRoute {
  const new();
  static const String path = '/account';
  @override
  AppPage buildPage(BuildContext context, GoRouterState state) {
    return AppPage(child: const AccountView());
  }
}
