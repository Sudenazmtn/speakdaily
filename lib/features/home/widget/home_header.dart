import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/auth/cubit/auth_cubit.dart';
import 'package:speakdaily/features/home/widget/streak_badge.dart';
import 'package:speakdaily/product/components/widgets/account_avatar.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/init/router/app_routes.dart';
import 'package:speakdaily/product/models/app_user_model.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class HomeHeader extends StatelessWidget {
  const new({required this.streakDays, super.key});

  final int streakDays;

  @override
  Widget build(BuildContext context) {
    final user = context.select<AuthCubit, AppUserModel?>(
      (cubit) => cubit.state.user,
    );
    final firstName = user?.firstName;
    return Row(
      spacing: AppSizes.s,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSizes.xxs,
            children: [
              Text(
                firstName == null
                    ? LocaleKeys.home_greeting.tr()
                    : LocaleKeys.home_greetingName.tr(args: [firstName]),
                style: context.textTheme.bodyLarge?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              Text(
                LocaleKeys.home_title.tr(),
                style: context.textTheme.headlineMedium,
              ),
            ],
          ),
        ),
        StreakBadge(days: streakDays),
        Tooltip(
          message: LocaleKeys.home_account.tr(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: () => const AccountRoute().push<void>(context),
            child: AccountAvatar(user: user),
          ),
        ),
      ],
    );
  }
}
