import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/auth/cubit/auth_form_cubit.dart';
import 'package:speakdaily/features/auth/widget/auth_form_feedback.dart';
import 'package:speakdaily/features/auth/widget/auth_scaffold.dart';
import 'package:speakdaily/features/auth/widget/register_form.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';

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
        child: const RegisterForm(),
      ),
    ),
  );
}
