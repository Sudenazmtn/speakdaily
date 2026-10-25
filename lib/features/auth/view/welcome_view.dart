import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/auth/cubit/auth_form_cubit.dart';
import 'package:speakdaily/features/auth/cubit/auth_form_state.dart';
import 'package:speakdaily/features/auth/widget/auth_footer_link.dart';
import 'package:speakdaily/features/auth/widget/auth_form_feedback.dart';
import 'package:speakdaily/features/auth/widget/welcome_feature_row.dart';
import 'package:speakdaily/features/auth/widget/welcome_hero.dart';
import 'package:speakdaily/product/components/animation/fade_slide_in.dart';
import 'package:speakdaily/product/components/background/aurora_background.dart';
import 'package:speakdaily/product/components/button/app_button.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/init/router/app_routes.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_constants.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/enums/auth_method.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class WelcomeView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => AuthFormCubit(),
    child: const _WelcomeBody(),
  );
}

final class _WelcomeBody extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AuroraBackground(
        child: SafeArea(
          child: AuthFormFeedback(
            child: Center(
              child: SingleChildScrollView(
                padding: AppPaddings.allXL,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AppSizes.authMaxWidth,
                  ),
                  child: Column(
                    spacing: AppSizes.xl,
                    children: [
                      const FadeSlideIn(child: WelcomeHero()),
                      const FadeSlideIn(
                        delay: AppDurations.staggerStep,
                        child: _WelcomeIntro(),
                      ),
                      FadeSlideIn(
                        delay: AppDurations.staggerStep * 2,
                        child: const _WelcomeFeatures(),
                      ),
                      FadeSlideIn(
                        delay: AppDurations.staggerStep * 2,
                        child: const _WelcomeActions(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

final class _WelcomeIntro extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: AppSizes.xs,
      children: [
        Text(AppConstants.appName, style: context.textTheme.headlineMedium),
        Text(
          LocaleKeys.welcome_tagline.tr(),
          textAlign: TextAlign.center,
          style: context.textTheme.bodyLarge?.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

final class _WelcomeFeatures extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: AppSizes.s,
      children: [
        WelcomeFeatureRow(
          icon: AppIcons.mic,
          text: LocaleKeys.welcome_featureScenarios.tr(),
          color: AppColors.cyan,
        ),
        WelcomeFeatureRow(
          icon: AppIcons.feedback,
          text: LocaleKeys.welcome_featureFeedback.tr(),
          color: AppColors.violet,
        ),
        WelcomeFeatureRow(
          icon: AppIcons.streak,
          text: LocaleKeys.welcome_featureStreak.tr(),
          color: AppColors.pink,
        ),
      ],
    );
  }
}

final class _WelcomeActions extends StatelessWidget {
  const new();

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
