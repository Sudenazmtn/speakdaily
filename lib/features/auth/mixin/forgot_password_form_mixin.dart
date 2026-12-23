import 'package:flutter/material.dart';
import 'package:speakdaily/features/auth/mixin/auth_form_mixin.dart';

mixin ForgotPasswordFormMixin<T extends StatefulWidget> on AuthFormMixin<T> {
  Future<void> submit() =>
      submitForm(() => formCubit.sendPasswordReset(email.text));
}
