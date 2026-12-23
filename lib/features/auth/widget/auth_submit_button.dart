import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/auth/cubit/auth_form_cubit.dart';
import 'package:speakdaily/features/auth/cubit/auth_form_state.dart';
import 'package:speakdaily/product/components/button/app_button.dart';
import 'package:speakdaily/product/utils/enums/auth_method.dart';

final class AuthSubmitButton extends StatelessWidget {
  const new({
    required this.label,
    required this.onSubmit,
    super.key,
    this.method = AuthMethod.email,
  });

  final String label;
  final VoidCallback onSubmit;
  final AuthMethod method;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthFormCubit, AuthFormState>(
      builder: (context, state) => AppButton(
        label: label,
        isLoading: state.isBusy(method),
        onPressed: state.isAnyBusy ? null : onSubmit,
      ),
    );
  }
}
