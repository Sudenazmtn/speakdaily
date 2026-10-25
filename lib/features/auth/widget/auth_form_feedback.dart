import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/auth/cubit/auth_form_cubit.dart';
import 'package:speakdaily/features/auth/cubit/auth_form_state.dart';
import 'package:speakdaily/product/components/feedback/app_snack_bar.dart';

final class AuthFormFeedback extends StatelessWidget {
  const new({
    required this.child,
    super.key,
    this.successMessage,
  });

  final Widget child;
  final String? successMessage;

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthFormCubit, AuthFormState>(
      listenWhen: (previous, current) =>
          previous.actionStatus != current.actionStatus,
      listener: (context, state) {
        final error = state.errorMessage;
        if (state.actionStatus.isFailure && error != null) {
          AppSnackBar.error(error);
        }
        final success = successMessage;
        if (state.actionStatus.isSuccess && success != null) {
          AppSnackBar.success(success);
        }
      },
      child: child,
    );
  }
}
