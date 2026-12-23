import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/auth/cubit/auth_form_cubit.dart';
import 'package:speakdaily/features/auth/widget/auth_form_feedback.dart';
import 'package:speakdaily/features/auth/widget/auth_scaffold.dart';
import 'package:speakdaily/features/auth/widget/login_form.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';

final class LoginView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => AuthFormCubit(),
    child: AuthScaffold(
      title: LocaleKeys.auth_loginTitle.tr(),
      subtitle: LocaleKeys.auth_loginSubtitle.tr(),
      child: const AuthFormFeedback(child: LoginForm()),
    ),
  );
}
