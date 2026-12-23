import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/auth/cubit/auth_form_state.dart';
import 'package:speakdaily/product/init/di/di_manager.dart';
import 'package:speakdaily/product/utils/constants/app_log_tags.dart';
import 'package:speakdaily/product/utils/enums/auth_method.dart';
import 'package:speakdaily/product/utils/enums/view_status.dart';
import 'package:speakdaily/product/utils/error/auth_exception.dart';
import 'package:speakdaily/product/utils/error/error_message_mapper.dart';

final class AuthFormCubit extends Cubit<AuthFormState> {
  new() : super(const AuthFormState());

  Future<void> continueAsGuest() =>
      _run(AuthMethod.guest, DIManager.authService.continueAsGuest);

  Future<void> signIn({required String email, required String password}) =>
      _run(
        AuthMethod.email,
        () => DIManager.authService.signInWithEmail(
          email: email,
          password: password,
        ),
      );

  Future<void> register({
    required String displayName,
    required String email,
    required String password,
  }) => _run(
    AuthMethod.email,
    () => DIManager.authService.registerWithEmail(
      displayName: displayName,
      email: email,
      password: password,
    ),
  );

  Future<void> continueWithGoogle() =>
      _run(AuthMethod.google, DIManager.authService.continueWithGoogle);

  Future<void> sendPasswordReset(String email) => _run(
    AuthMethod.passwordReset,
    () => DIManager.authService.sendPasswordReset(email),
  );

  Future<void> _run(AuthMethod method, Future<void> Function() action) async {
    if (state.isAnyBusy) return;
    emit(
      state.copyWith(
        actionStatus: ViewStatus.loading,
        activeMethod: method,
        errorMessage: null,
      ),
    );
    try {
      await action();
      if (isClosed) return;
      emit(state.copyWith(actionStatus: ViewStatus.success));
    } on AuthException catch (e, st) {
      if (isClosed) return;
      if (e.isCancelled) {
        emit(state.copyWith(actionStatus: ViewStatus.initial));
        return;
      }
      _fail(e, st, method);
    } on Object catch (e, st) {
      _fail(e, st, method);
    }
  }

  void _fail(Object error, StackTrace stackTrace, AuthMethod method) {
    DIManager.errorReporter.recordError(
      error,
      stackTrace,
      reason: AppLogTags.authForm(method.name),
    );
    if (isClosed) return;
    emit(
      state.copyWith(
        actionStatus: ViewStatus.failure,
        errorMessage: ErrorMessageMapper.fromException(error),
      ),
    );
  }
}
