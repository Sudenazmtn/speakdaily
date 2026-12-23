import 'package:flutter/material.dart';
import 'package:speakdaily/features/auth/mixin/auth_form_mixin.dart';

mixin RegisterFormMixin<T extends StatefulWidget> on AuthFormMixin<T> {
  final TextEditingController name = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController confirmation = TextEditingController();

  Future<void> submit() => submitForm(
    () => formCubit.register(
      displayName: name.text,
      email: email.text,
      password: password.text,
    ),
  );

  @override
  void dispose() {
    name.dispose();
    password.dispose();
    confirmation.dispose();
    super.dispose();
  }
}
