import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/auth/cubit/auth_cubit.dart';
import 'package:speakdaily/product/components/button/app_button.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class SignOutSection extends StatelessWidget {
  const new({required this.isGuest, super.key});

  final bool isGuest;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSizes.xs,
      children: [
        AppButton(
          label: isGuest
              ? LocaleKeys.account_guestSignOut.tr()
              : LocaleKeys.account_signOut.tr(),
          icon: AppIcons.logout,
          variant: AppButtonVariant.secondary,
          onPressed: context.read<AuthCubit>().signOut,
        ),
        if (isGuest)
          Text(
            LocaleKeys.account_guestSignOutWarning.tr(),
            textAlign: TextAlign.center,
            style: context.textTheme.bodySmall,
          ),
      ],
    );
  }
}
