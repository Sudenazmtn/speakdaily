import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:speakdaily/product/utils/enums/auth_method.dart';
import 'package:speakdaily/product/utils/enums/view_status.dart';

part 'auth_form_state.freezed.dart';

@freezed
abstract class AuthFormState with _$AuthFormState {
  const factory({
    @Default(ViewStatus.initial) ViewStatus actionStatus,
    AuthMethod? activeMethod,
    String? errorMessage,
  }) = _AuthFormState;

  const new _();

  bool isBusy(AuthMethod method) =>
      actionStatus.isLoading && activeMethod == method;

  bool get isAnyBusy => actionStatus.isLoading;
}
