import 'package:flutter_test/flutter_test.dart';
import 'package:speakdaily/features/auth/cubit/auth_cubit.dart';
import 'package:speakdaily/features/auth/cubit/auth_form_cubit.dart';
import 'package:speakdaily/product/init/config/app_runtime.dart';
import 'package:speakdaily/product/init/di/service_locator.dart';
import 'package:speakdaily/product/models/app_user_model.dart';
import 'package:speakdaily/product/services/auth/auth_service.dart';
import 'package:speakdaily/product/services/auth/local_auth_service.dart';
import 'package:speakdaily/product/utils/enums/auth_status.dart';
import 'package:speakdaily/product/utils/enums/demo_reason.dart';
import 'package:speakdaily/product/utils/enums/view_status.dart';
import 'package:speakdaily/product/utils/error/auth_exception.dart';
import 'package:speakdaily/product/utils/error/console_error_reporter.dart';
import 'package:speakdaily/product/utils/error/error_reporter.dart';

final class _CancellingAuthService implements AuthService {
  final LocalAuthService _inner = LocalAuthService();

  @override
  Future<void> continueWithGoogle() async =>
      throw const AuthException(AuthError.cancelled);

  @override
  Stream<AppUserModel?> authStateChanges() => _inner.authStateChanges();

  @override
  AppUserModel? get currentUser => _inner.currentUser;

  @override
  String get requireUserId => _inner.requireUserId;

  @override
  Future<void> continueAsGuest() => _inner.continueAsGuest();

  @override
  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) => _inner.signInWithEmail(email: email, password: password);

  @override
  Future<void> registerWithEmail({
    required String displayName,
    required String email,
    required String password,
  }) => _inner.registerWithEmail(
    displayName: displayName,
    email: email,
    password: password,
  );

  @override
  Future<void> sendPasswordReset(String email) =>
      _inner.sendPasswordReset(email);

  @override
  Future<void> signOut() => _inner.signOut();
}

void main() {
  late AuthService auth;
  late AuthCubit authCubit;

  Future<void> register(AuthService service) async {
    await getIt.reset();
    auth = service;
    getIt
      ..registerSingleton<AppRuntime>(
        const AppRuntime.demo(DemoReason.firebaseNotConfigured),
      )
      ..registerSingleton<ErrorReporter>(const ConsoleErrorReporter())
      ..registerSingleton<AuthService>(auth);
    authCubit = AuthCubit(auth);
    await authCubit.ready;
  }

  setUp(() => register(LocalAuthService()));
  tearDown(() => authCubit.close());

  Future<void> settle() => Future<void>.delayed(Duration.zero);

  test('starts signed out', () {
    expect(authCubit.state.status, AuthStatus.signedOut);
  });

  test('guest who registers keeps the same uid and becomes a member', () async {
    final form = AuthFormCubit();
    await form.continueAsGuest();
    await settle();
    expect(authCubit.state.status, AuthStatus.guest);
    final guestUid = authCubit.state.user?.uid;

    await form.register(
      displayName: 'Sudenaz Metin',
      email: 'sude@mail.com',
      password: 'secret123',
    );
    await settle();

    expect(form.state.actionStatus, ViewStatus.success);
    expect(authCubit.state.status, AuthStatus.member);
    expect(authCubit.state.user?.uid, guestUid);
    expect(authCubit.state.user?.firstName, 'Sudenaz');
    await form.close();
  });

  test('wrong password shows an error and stays signed out', () async {
    final form = AuthFormCubit();
    await form.register(
      displayName: 'Sude',
      email: 'sude@mail.com',
      password: 'secret123',
    );
    await authCubit.signOut();
    await settle();

    await form.signIn(email: 'sude@mail.com', password: 'wrong-pass');

    expect(form.state.actionStatus, ViewStatus.failure);
    expect(form.state.errorMessage, isNotNull);
    expect(authCubit.state.status, AuthStatus.signedOut);
    await form.close();
  });

  test('registering an existing email fails', () async {
    final form = AuthFormCubit();
    await form.register(
      displayName: 'Sude',
      email: 'sude@mail.com',
      password: 'secret123',
    );
    await authCubit.signOut();
    await form.register(
      displayName: 'Other',
      email: 'SUDE@mail.com',
      password: 'secret456',
    );
    expect(form.state.actionStatus, ViewStatus.failure);
    await form.close();
  });

  test('cancelled Google sign-in is silent', () async {
    await authCubit.close();
    await register(_CancellingAuthService());
    final form = AuthFormCubit();

    await form.continueWithGoogle();

    expect(form.state.actionStatus, ViewStatus.initial);
    expect(form.state.errorMessage, isNull);
    await form.close();
  });

  test('sign out returns to signed out', () async {
    await auth.continueAsGuest();
    await settle();
    await authCubit.signOut();
    await settle();
    expect(authCubit.state.status, AuthStatus.signedOut);
    expect(authCubit.state.user, isNull);
  });

  test('AppUserModel status follows the guest flag', () {
    expect(
      const AppUserModel(uid: 'x', isGuest: true).status,
      AuthStatus.guest,
    );
  });
}
