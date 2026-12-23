import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/auth/cubit/auth_state.dart';
import 'package:speakdaily/product/init/di/di_manager.dart';
import 'package:speakdaily/product/models/app_user_model.dart';
import 'package:speakdaily/product/services/auth/auth_service.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';
import 'package:speakdaily/product/utils/constants/app_log_tags.dart';
import 'package:speakdaily/product/utils/enums/auth_status.dart';

final class AuthCubit extends Cubit<AuthState> {
  new(this._auth) : super(const AuthState()) {
    _subscription = _auth.authStateChanges().listen(
      _onUserChanged,
      onError: (Object e, StackTrace st) => DIManager.errorReporter.recordError(
        e,
        st,
        reason: AppLogTags.authChanges,
      ),
    );
  }

  final AuthService _auth;
  final Completer<void> _ready = Completer<void>();
  late final StreamSubscription<AppUserModel?> _subscription;

  Future<void> get ready => _ready.future.timeout(
    AppDurations.authReadyTimeout,
    onTimeout: () {
      if (state.status == AuthStatus.unknown && !isClosed) {
        emit(state.copyWith(status: AuthStatus.signedOut));
      }
    },
  );

  Future<void> signOut() async {
    try {
      await _auth.signOut();
    } on Object catch (e, st) {
      DIManager.errorReporter.recordError(
        e,
        st,
        reason: AppLogTags.authSignOut,
      );
    }
  }

  void _onUserChanged(AppUserModel? user) {
    if (isClosed) return;
    emit(
      AuthState(status: user?.status ?? AuthStatus.signedOut, user: user),
    );
    DIManager.errorReporter.setUserId(user?.uid);
    if (!_ready.isCompleted) _ready.complete();
  }

  @override
  Future<void> close() async {
    await _subscription.cancel();
    await super.close();
  }
}
