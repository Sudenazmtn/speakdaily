import 'package:flutter/material.dart';
import 'package:speakdaily/features/auth/mixin/auth_form_mixin.dart';

mixin LoginFormMixin<T extends StatefulWidget> on AuthFormMixin<T> {
  final TextEditingController password = TextEditingController();

  Future<void> submit() => submitForm(
    () => formCubit.signIn(email: email.text, password: password.text),
  );

  @override
  void dispose() {
    password.dispose();
    super.dispose();
  }
}
