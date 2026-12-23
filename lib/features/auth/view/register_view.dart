import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/auth/cubit/auth_cubit.dart';
import 'package:speakdaily/features/auth/cubit/auth_form_cubit.dart';
import 'package:speakdaily/features/auth/cubit/auth_form_state.dart';
import 'package:speakdaily/features/auth/widget/auth_divider.dart';
import 'package:speakdaily/features/auth/widget/auth_footer_link.dart';
import 'package:speakdaily/features/auth/widget/auth_form_feedback.dart';
import 'package:speakdaily/features/auth/widget/auth_notice.dart';
import 'package:speakdaily/features/auth/widget/auth_scaffold.dart';
import 'package:speakdaily/features/auth/widget/auth_text_field.dart';
import 'package:speakdaily/features/auth/widget/google_sign_in_button.dart';
import 'package:speakdaily/product/components/button/app_button.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/init/router/app_routes.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_constants.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/enums/auth_method.dart';
import 'package:speakdaily/product/utils/validators/auth_validators.dart';

final class RegisterView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => AuthFormCubit(),
    child: AuthScaffold(
      title: LocaleKeys.auth_registerTitle.tr(),
      subtitle: LocaleKeys.auth_registerSubtitle.tr(),
      child: AuthFormFeedback(
        successMessage: LocaleKeys.auth_registered.tr(),
        child: const _RegisterForm(),
      ),
    ),
  );
}

final class _RegisterForm extends StatefulWidget {
  const new();

  @override
  State<_RegisterForm> createState() => _RegisterFormState();
}

final class _RegisterFormState extends State<_RegisterForm> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    await context.read<AuthFormCubit>().register(
      displayName: _name.text,
      email: _email.text,
      password: _password.text,
    );
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isGuest = context.select<AuthCubit, bool>(
      (cubit) => cubit.state.status.isGuest,
    );
    return Form(
      key: _formKey,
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
              controller: _name,
              label: LocaleKeys.auth_name.tr(),
              icon: AppIcons.person,
              validator: AuthValidators.displayName,
              keyboardType: TextInputType.name,
              autofillHints: const [AutofillHints.name],
            ),
            AuthTextField(
              controller: _email,
              label: LocaleKeys.auth_email.tr(),
              icon: AppIcons.email,
              validator: AuthValidators.email,
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [AutofillHints.email],
            ),
            AuthTextField(
              controller: _password,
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
              controller: _confirm,
              label: LocaleKeys.auth_confirmPassword.tr(),
              icon: AppIcons.lock,
              validator: AuthValidators.confirmPassword(() => _password.text),
              textInputAction: TextInputAction.done,
              onSubmitted: _submit,
              isPassword: true,
            ),
            BlocBuilder<AuthFormCubit, AuthFormState>(
              builder: (context, state) => AppButton(
                label: LocaleKeys.auth_registerButton.tr(),
                isLoading: state.isBusy(AuthMethod.email),
                onPressed: state.isAnyBusy ? null : _submit,
              ),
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
