import 'package:speakdaily/product/init/router/app_routes.dart';
import 'package:speakdaily/product/utils/enums/auth_status.dart';

abstract final class AuthRedirect {
  static const Set<String> _formRoutes = {
    LoginRoute.path,
    RegisterRoute.path,
    ForgotPasswordRoute.path,
  };

  static String? resolve({
    required AuthStatus status,
    required String location,
  }) {
    final onWelcome = location == WelcomeRoute.path;
    final onForm = _formRoutes.contains(location);
    return switch (status) {
      AuthStatus.unknown => null,
      AuthStatus.signedOut => onWelcome || onForm ? null : WelcomeRoute.path,
      AuthStatus.guest => onWelcome ? HomeRoute.path : null,
      AuthStatus.member => onWelcome || onForm ? HomeRoute.path : null,
    };
  }
}
