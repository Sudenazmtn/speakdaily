import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/auth/cubit/auth_cubit.dart';
import 'package:speakdaily/features/auth/mixin/auth_form_mixin.dart';
import 'package:speakdaily/features/auth/mixin/login_form_mixin.dart';
import 'package:speakdaily/features/auth/widget/auth_divider.dart';
import 'package:speakdaily/features/auth/widget/auth_footer_link.dart';
import 'package:speakdaily/features/auth/widget/auth_notice.dart';
import 'package:speakdaily/features/auth/widget/auth_submit_button.dart';
import 'package:speakdaily/features/auth/widget/auth_text_field.dart';
import 'package:speakdaily/features/auth/widget/google_sign_in_button.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/init/router/app_routes.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/validators/auth_validators.dart';

final class LoginForm extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

final class _LoginFormState extends State<LoginForm>
    with AuthFormMixin<LoginForm>, LoginFormMixin<LoginForm> {
  @override
  Widget build(BuildContext context) {
    final isGuest = context.select<AuthCubit, bool>(
      (cubit) => cubit.state.status.isGuest,
    );
    return Form(
      key: formKey,
      child: AutofillGroup(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSizes.m,
          children: [
            if (isGuest)
              AuthNotice(
                message: LocaleKeys.auth_guestLoginWarning.tr(),
                icon: AppIcons.info,
                color: AppColors.amber,
              ),
            AuthTextField(
              controller: email,
              label: LocaleKeys.auth_email.tr(),
              icon: AppIcons.email,
              validator: AuthValidators.email,
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [AutofillHints.email],
            ),
            AuthTextField(
              controller: password,
              label: LocaleKeys.auth_password.tr(),
              icon: AppIcons.lock,
              validator: AuthValidators.loginPassword,
              autofillHints: const [AutofillHints.password],
              textInputAction: TextInputAction.done,
              onSubmitted: submit,
              isPassword: true,
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () =>
                    const ForgotPasswordRoute().push<void>(context),
                child: Text(LocaleKeys.auth_forgotPassword.tr()),
              ),
            ),
            AuthSubmitButton(
              label: LocaleKeys.auth_loginButton.tr(),
              onSubmit: submit,
            ),
            const AuthDivider(),
            const GoogleSignInButton(),
            AuthFooterLink(
              question: LocaleKeys.auth_noAccount.tr(),
              action: LocaleKeys.auth_goRegister.tr(),
              onTap: () => const RegisterRoute().pushReplacement(context),
            ),
          ],
        ),
      ),
    );
  }
}
