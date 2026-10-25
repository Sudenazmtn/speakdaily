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
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/enums/auth_method.dart';
import 'package:speakdaily/product/utils/validators/auth_validators.dart';

final class LoginView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => AuthFormCubit(),
    child: AuthScaffold(
      title: LocaleKeys.auth_loginTitle.tr(),
      subtitle: LocaleKeys.auth_loginSubtitle.tr(),
      child: const AuthFormFeedback(child: _LoginForm()),
    ),
  );
}

final class _LoginForm extends StatefulWidget {
  const new();

  @override
  State<_LoginForm> createState() => _LoginFormState();
}

final class _LoginFormState extends State<_LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    await context.read<AuthFormCubit>().signIn(
      email: _email.text,
      password: _password.text,
    );
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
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
                message: LocaleKeys.auth_guestLoginWarning.tr(),
                icon: AppIcons.info,
                color: AppColors.amber,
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
              validator: AuthValidators.loginPassword,
              autofillHints: const [AutofillHints.password],
              textInputAction: TextInputAction.done,
              onSubmitted: _submit,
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
            BlocBuilder<AuthFormCubit, AuthFormState>(
              builder: (context, state) => AppButton(
                label: LocaleKeys.auth_loginButton.tr(),
                isLoading: state.isBusy(AuthMethod.email),
                onPressed: state.isAnyBusy ? null : _submit,
              ),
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
