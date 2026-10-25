import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/auth/cubit/auth_form_cubit.dart';
import 'package:speakdaily/features/auth/cubit/auth_form_state.dart';
import 'package:speakdaily/features/auth/widget/auth_form_feedback.dart';
import 'package:speakdaily/features/auth/widget/auth_notice.dart';
import 'package:speakdaily/features/auth/widget/auth_scaffold.dart';
import 'package:speakdaily/features/auth/widget/auth_text_field.dart';
import 'package:speakdaily/product/components/button/app_button.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/enums/auth_method.dart';
import 'package:speakdaily/product/utils/validators/auth_validators.dart';

final class ForgotPasswordView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => AuthFormCubit(),
    child: AuthScaffold(
      title: LocaleKeys.auth_forgotTitle.tr(),
      subtitle: LocaleKeys.auth_forgotSubtitle.tr(),
      child: const AuthFormFeedback(child: _ForgotPasswordForm()),
    ),
  );
}

final class _ForgotPasswordForm extends StatefulWidget {
  const new();

  @override
  State<_ForgotPasswordForm> createState() => _ForgotPasswordFormState();
}

final class _ForgotPasswordFormState extends State<_ForgotPasswordForm> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    await context.read<AuthFormCubit>().sendPasswordReset(_email.text);
  }

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthFormCubit, AuthFormState>(
      builder: (context, state) => Form(
        key: _formKey,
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
              controller: _email,
              label: LocaleKeys.auth_email.tr(),
              icon: AppIcons.email,
              validator: AuthValidators.email,
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [AutofillHints.email],
              textInputAction: TextInputAction.done,
              onSubmitted: _submit,
            ),
            AppButton(
              label: LocaleKeys.auth_sendResetLink.tr(),
              isLoading: state.isBusy(AuthMethod.passwordReset),
              onPressed: state.isAnyBusy ? null : _submit,
            ),
          ],
        ),
      ),
    );
  }
}
