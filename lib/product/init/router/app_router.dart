import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:speakdaily/product/init/di/di_manager.dart';
import 'package:speakdaily/product/init/router/app_routes.dart';
import 'package:speakdaily/product/init/router/auth_redirect.dart';
import 'package:speakdaily/product/init/router/stream_listenable.dart';

abstract final class AppRouter {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static final GoRouter config = GoRouter(
    initialLocation: HomeRoute.path,
    navigatorKey: navigatorKey,
    routes: $appRoutes,
    refreshListenable: StreamListenable(DIManager.authCubit.stream),
    redirect: (context, state) => AuthRedirect.resolve(
      status: DIManager.authCubit.state.status,
      location: state.matchedLocation,
    ),
  );
}
