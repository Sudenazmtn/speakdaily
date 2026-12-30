import 'package:flutter_test/flutter_test.dart';
import 'package:speakdaily/product/init/router/app_routes.dart';
import 'package:speakdaily/product/init/router/auth_redirect.dart';
import 'package:speakdaily/product/utils/enums/auth_status.dart';

void main() {
  String? resolve(AuthStatus status, String location) =>
      AuthRedirect.resolve(status: status, location: location);

  test('signed-out users are sent to welcome from protected pages', () {
    expect(resolve(AuthStatus.signedOut, HomeRoute.path), WelcomeRoute.path);
    expect(resolve(AuthStatus.signedOut, AccountRoute.path), WelcomeRoute.path);
    expect(resolve(AuthStatus.signedOut, HistoryRoute.path), WelcomeRoute.path);
    expect(
      resolve(AuthStatus.signedOut, '/conversation/cafe'),
      WelcomeRoute.path,
    );
  });

  test('signed-out users may open welcome and the auth forms', () {
    for (final path in [
      WelcomeRoute.path,
      LoginRoute.path,
      RegisterRoute.path,
      ForgotPasswordRoute.path,
    ]) {
      expect(resolve(AuthStatus.signedOut, path), isNull, reason: path);
    }
  });

  test('guests skip welcome but can open login and register to upgrade', () {
    expect(resolve(AuthStatus.guest, WelcomeRoute.path), HomeRoute.path);
    expect(resolve(AuthStatus.guest, LoginRoute.path), isNull);
    expect(resolve(AuthStatus.guest, RegisterRoute.path), isNull);
    expect(resolve(AuthStatus.guest, HomeRoute.path), isNull);
  });

  test('members leave every auth page for home', () {
    for (final path in [
      WelcomeRoute.path,
      LoginRoute.path,
      RegisterRoute.path,
      ForgotPasswordRoute.path,
    ]) {
      expect(resolve(AuthStatus.member, path), HomeRoute.path, reason: path);
    }
    expect(resolve(AuthStatus.member, AccountRoute.path), isNull);
  });

  test('unknown status never redirects', () {
    expect(resolve(AuthStatus.unknown, HomeRoute.path), isNull);
  });
}
