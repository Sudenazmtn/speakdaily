import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:speakdaily/product/models/app_user_model.dart';
import 'package:speakdaily/product/utils/enums/auth_status.dart';

part 'auth_state.freezed.dart';

@freezed
abstract class AuthState with _$AuthState {
  const factory({
    @Default(AuthStatus.unknown) AuthStatus status,
    AppUserModel? user,
  }) = _AuthState;
}
