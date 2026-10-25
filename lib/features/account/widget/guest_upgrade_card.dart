import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:speakdaily/product/components/button/app_button.dart';
import 'package:speakdaily/product/components/card/glass_card.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/init/router/app_routes.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_radius.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class GuestUpgradeCard extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: AppPaddings.allXL,
      borderRadius: AppRadius.allXXL,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSizes.s,
        children: [
          Row(
            spacing: AppSizes.xs,
            children: [
              const Icon(AppIcons.cloud, color: AppColors.green),
              Expanded(
                child: Text(
                  LocaleKeys.account_upgradeTitle.tr(),
                  style: context.textTheme.titleMedium,
                ),
              ),
            ],
          ),
          Text(
            LocaleKeys.account_upgradeBody.tr(),
            style: context.textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSizes.xs),
          AppButton(
            label: LocaleKeys.welcome_register.tr(),
            onPressed: () => const RegisterRoute().push<void>(context),
          ),
          AppButton(
            label: LocaleKeys.welcome_login.tr(),
            variant: AppButtonVariant.secondary,
            onPressed: () => const LoginRoute().push<void>(context),
          ),
        ],
      ),
    );
  }
}
