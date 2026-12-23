import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/auth/cubit/auth_form_cubit.dart';
import 'package:speakdaily/features/auth/widget/auth_form_feedback.dart';
import 'package:speakdaily/features/auth/widget/welcome_actions.dart';
import 'package:speakdaily/features/auth/widget/welcome_intro.dart';
import 'package:speakdaily/features/auth/widget/welcome_preview.dart';
import 'package:speakdaily/product/components/animation/fade_slide_in.dart';
import 'package:speakdaily/product/components/background/aurora_background.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';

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
            child: LayoutBuilder(
              builder: (context, constraints) => Center(
                child: SingleChildScrollView(
                  padding: AppPaddings.horizontalXL,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: AppSizes.authMaxWidth,
                      minHeight: math.min(
                        constraints.maxHeight,
                        AppSizes.welcomeMaxHeight,
                      ),
                    ),
                    child: const _WelcomeSections(),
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

final class _WelcomeSections extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPaddings.verticalM,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        spacing: AppSizes.l,
        children: [
          const FadeSlideIn(child: WelcomeIntro()),
          const FadeSlideIn(
            delay: AppDurations.staggerStep,
            child: WelcomePreview(),
          ),
          FadeSlideIn(
            delay: AppDurations.staggerStep * 2,
            child: const WelcomeActions(),
          ),
        ],
      ),
    );
  }
}
