import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/auth/cubit/auth_form_cubit.dart';
import 'package:speakdaily/features/auth/cubit/auth_form_state.dart';
import 'package:speakdaily/features/auth/mixin/auth_form_mixin.dart';
import 'package:speakdaily/features/auth/mixin/forgot_password_form_mixin.dart';
import 'package:speakdaily/features/auth/widget/auth_notice.dart';
import 'package:speakdaily/features/auth/widget/auth_submit_button.dart';
import 'package:speakdaily/features/auth/widget/auth_text_field.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/enums/auth_method.dart';
import 'package:speakdaily/product/utils/validators/auth_validators.dart';

final class ForgotPasswordForm extends StatefulWidget {
  const new({super.key});

  @override
  State<ForgotPasswordForm> createState() => _ForgotPasswordFormState();
}

final class _ForgotPasswordFormState extends State<ForgotPasswordForm>
    with
        AuthFormMixin<ForgotPasswordForm>,
        ForgotPasswordFormMixin<ForgotPasswordForm> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthFormCubit, AuthFormState>(
      builder: (context, state) => Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSizes.m,
          children: [
            if (state.actionStatus.isSuccess)
              AuthNotice(
                message: LocaleKeys.auth_resetSent.tr(),
                icon: AppIcons.mailSent,
                color: AppColors.green,
              ),
            AuthTextField(
              controller: email,
              label: LocaleKeys.auth_email.tr(),
              icon: AppIcons.email,
              validator: AuthValidators.email,
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [AutofillHints.email],
              textInputAction: TextInputAction.done,
              onSubmitted: submit,
            ),
            AuthSubmitButton(
              label: LocaleKeys.auth_sendResetLink.tr(),
              method: AuthMethod.passwordReset,
              onSubmit: submit,
            ),
          ],
        ),
      ),
    );
  }
}
