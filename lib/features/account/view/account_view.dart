import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:speakdaily/features/account/widget/account_header.dart';
import 'package:speakdaily/features/account/widget/guest_upgrade_card.dart';
import 'package:speakdaily/features/account/widget/sign_out_section.dart';
import 'package:speakdaily/features/auth/cubit/auth_cubit.dart';
import 'package:speakdaily/features/auth/cubit/auth_state.dart';
import 'package:speakdaily/product/components/animation/fade_slide_in.dart';
import 'package:speakdaily/product/components/background/aurora_background.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class AccountView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AuroraBackground(
        child: SafeArea(
          child: BlocBuilder<AuthCubit, AuthState>(
            builder: (context, state) {
              final isGuest = state.status.isGuest;
              return ListView(
                padding: AppPaddings.horizontalXL + AppPaddings.bottomXXXL,
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: context.pop,
                        icon: const Icon(AppIcons.back),
                      ),
                      Text(
                        LocaleKeys.account_title.tr(),
                        style: context.textTheme.titleLarge,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSizes.l),
                  FadeSlideIn(child: AccountHeader(user: state.user)),
                  const SizedBox(height: AppSizes.xxxl),
                  if (isGuest) ...[
                    const FadeSlideIn(
                      delay: AppDurations.staggerStep,
                      child: GuestUpgradeCard(),
                    ),
                    const SizedBox(height: AppSizes.xxxl),
                  ],
                  SignOutSection(isGuest: isGuest),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
