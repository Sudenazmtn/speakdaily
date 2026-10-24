import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:speakdaily/product/init/router/app_routes.dart';

abstract final class AppRouter {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static final GoRouter config = GoRouter(
    initialLocation: HomeRoute.path,
    navigatorKey: navigatorKey,
    routes: $appRoutes,
  );
}
