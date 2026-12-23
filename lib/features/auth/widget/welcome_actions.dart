import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/auth/cubit/auth_form_cubit.dart';
import 'package:speakdaily/features/auth/cubit/auth_form_state.dart';
import 'package:speakdaily/features/auth/widget/auth_footer_link.dart';
import 'package:speakdaily/product/components/button/app_button.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/init/router/app_routes.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/enums/auth_method.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class WelcomeActions extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthFormCubit, AuthFormState>(
      builder: (context, state) => Column(
        spacing: AppSizes.s,
        children: [
          AppButton(
            label: LocaleKeys.welcome_startAsGuest.tr(),
            icon: AppIcons.mic,
            isLoading: state.isBusy(AuthMethod.guest),
            onPressed: state.isAnyBusy
                ? null
                : context.read<AuthFormCubit>().continueAsGuest,
          ),
          Text(
            LocaleKeys.welcome_guestHint.tr(),
            textAlign: TextAlign.center,
            style: context.textTheme.bodySmall,
          ),
          const SizedBox(height: AppSizes.xs),
          AppButton(
            label: LocaleKeys.welcome_login.tr(),
            variant: AppButtonVariant.secondary,
            onPressed: () => const LoginRoute().push<void>(context),
          ),
          AuthFooterLink(
            question: LocaleKeys.auth_noAccount.tr(),
            action: LocaleKeys.welcome_register.tr(),
            onTap: () => const RegisterRoute().push<void>(context),
          ),
        ],
      ),
    );
  }
}
