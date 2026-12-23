import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/auth/cubit/auth_cubit.dart';
import 'package:speakdaily/features/auth/mixin/auth_form_mixin.dart';
import 'package:speakdaily/features/auth/mixin/register_form_mixin.dart';
import 'package:speakdaily/features/auth/widget/auth_divider.dart';
import 'package:speakdaily/features/auth/widget/auth_footer_link.dart';
import 'package:speakdaily/features/auth/widget/auth_notice.dart';
import 'package:speakdaily/features/auth/widget/auth_submit_button.dart';
import 'package:speakdaily/features/auth/widget/auth_text_field.dart';
import 'package:speakdaily/features/auth/widget/google_sign_in_button.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/init/router/app_routes.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_constants.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/validators/auth_validators.dart';

final class RegisterForm extends StatefulWidget {
  const new({super.key});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

final class _RegisterFormState extends State<RegisterForm>
    with AuthFormMixin<RegisterForm>, RegisterFormMixin<RegisterForm> {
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
                message: LocaleKeys.auth_guestKeepsProgress.tr(),
                icon: AppIcons.cloud,
                color: AppColors.green,
              ),
            AuthTextField(
              controller: name,
              label: LocaleKeys.auth_name.tr(),
              icon: AppIcons.person,
              validator: AuthValidators.displayName,
              keyboardType: TextInputType.name,
              autofillHints: const [AutofillHints.name],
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
              validator: AuthValidators.password,
              helper: LocaleKeys.auth_passwordHint.tr(
                args: ['${AppConstants.minPasswordLength}'],
              ),
              autofillHints: const [AutofillHints.newPassword],
              isPassword: true,
            ),
            AuthTextField(
              controller: confirmation,
              label: LocaleKeys.auth_confirmPassword.tr(),
              icon: AppIcons.lock,
              validator: AuthValidators.confirmPassword(() => password.text),
              textInputAction: TextInputAction.done,
              onSubmitted: submit,
              isPassword: true,
            ),
            AuthSubmitButton(
              label: LocaleKeys.auth_registerButton.tr(),
              onSubmit: submit,
            ),
            const AuthDivider(),
            const GoogleSignInButton(),
            AuthFooterLink(
              question: LocaleKeys.auth_haveAccount.tr(),
              action: LocaleKeys.auth_goLogin.tr(),
              onTap: () => const LoginRoute().pushReplacement(context),
            ),
          ],
        ),
      ),
    );
  }
}
