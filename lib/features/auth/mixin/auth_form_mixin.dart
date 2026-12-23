import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/auth/cubit/auth_form_cubit.dart';

mixin AuthFormMixin<T extends StatefulWidget> on State<T> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController email = TextEditingController();

  AuthFormCubit get formCubit => context.read<AuthFormCubit>();

  Future<void> submitForm(Future<void> Function() action) async {
    if (formKey.currentState?.validate() ?? false) await action();
  }

  @override
  void dispose() {
    email.dispose();
    super.dispose();
  }
}
