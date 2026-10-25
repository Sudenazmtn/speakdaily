import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/auth/cubit/auth_form_cubit.dart';
import 'package:speakdaily/features/auth/cubit/auth_form_state.dart';
import 'package:speakdaily/product/components/button/app_button.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/enums/auth_method.dart';

final class GoogleSignInButton extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthFormCubit, AuthFormState>(
      builder: (context, state) => AppButton(
        label: LocaleKeys.auth_google.tr(),
        icon: AppIcons.google,
        variant: AppButtonVariant.secondary,
        isLoading: state.isBusy(AuthMethod.google),
        onPressed: state.isAnyBusy
            ? null
            : context.read<AuthFormCubit>().continueWithGoogle,
      ),
    );
  }
}
