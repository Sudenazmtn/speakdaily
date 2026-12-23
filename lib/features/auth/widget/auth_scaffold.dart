import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:speakdaily/product/components/animation/fade_slide_in.dart';
import 'package:speakdaily/product/components/background/aurora_background.dart';
import 'package:speakdaily/product/components/brand/brand_mark.dart';
import 'package:speakdaily/product/components/button/app_icon_button.dart';
import 'package:speakdaily/product/init/router/app_routes.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class AuthScaffold extends StatelessWidget {
  const new({
    required this.title,
    required this.subtitle,
    required this.child,
    super.key,
  });

  final String title;
  final String subtitle;
  final Widget child;

  void _goBack(BuildContext context) =>
      context.canPop() ? context.pop() : const WelcomeRoute().go(context);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AuroraBackground(
        child: SafeArea(
          child: Align(
            alignment: Alignment.topCenter,
            child: SingleChildScrollView(
              padding:
                  AppPaddings.horizontalXL +
                  AppPaddings.topM +
                  AppPaddings.bottomXXXL,
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AppSizes.authMaxWidth,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: AppSizes.xl,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: AppIconButton(
                        icon: AppIcons.back,
                        tooltip: MaterialLocalizations.of(
                          context,
                        ).backButtonTooltip,
                        onTap: () => _goBack(context),
                      ),
                    ),
                    FadeSlideIn(
                      child: _AuthHeader(title: title, subtitle: subtitle),
                    ),
                    FadeSlideIn(
                      delay: AppDurations.staggerStep,
                      child: child,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

final class _AuthHeader extends StatelessWidget {
  const new({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSizes.xs,
      children: [
        const BrandMark(size: AppSizes.boxS),
        const SizedBox(height: AppSizes.xxs),
        Text(title, style: context.textTheme.headlineMedium),
        Text(
          subtitle,
          style: context.textTheme.bodyLarge?.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
