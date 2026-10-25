import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:speakdaily/product/components/animation/fade_slide_in.dart';
import 'package:speakdaily/product/components/background/aurora_background.dart';
import 'package:speakdaily/product/components/card/glass_card.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_radius.dart';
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AuroraBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: AppPaddings.horizontalXL + AppPaddings.bottomXXXL,
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AppSizes.authMaxWidth,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (context.canPop())
                      IconButton(
                        onPressed: context.pop,
                        icon: const Icon(AppIcons.back),
                      ),
                    const SizedBox(height: AppSizes.xs),
                    FadeSlideIn(
                      child: Text(
                        title,
                        style: context.textTheme.headlineMedium,
                      ),
                    ),
                    const SizedBox(height: AppSizes.xs),
                    Text(subtitle, style: context.textTheme.bodyMedium),
                    const SizedBox(height: AppSizes.xl),
                    GlassCard(
                      padding: AppPaddings.allXL,
                      borderRadius: AppRadius.allXXL,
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
