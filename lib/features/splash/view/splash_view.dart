import 'package:flutter/material.dart';
import 'package:speakdaily/product/components/animation/fade_slide_in.dart';
import 'package:speakdaily/product/components/background/aurora_background.dart';
import 'package:speakdaily/product/components/brand/brand_mark.dart';
import 'package:speakdaily/product/init/theme/app_theme.dart';
import 'package:speakdaily/product/utils/constants/app_constants.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class SplashView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: AppTheme.dark,
      child: const Directionality(
        textDirection: TextDirection.ltr,
        child: AuroraBackground(
          child: Stack(
            alignment: Alignment.center,
            children: [
              BrandMark(size: AppSizes.splashMark, animated: true),
              _SplashName(),
            ],
          ),
        ),
      ),
    );
  }
}

final class _SplashName extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: const Offset(0, AppSizes.splashMark / 2 + AppSizes.boxXS),
      child: FadeSlideIn(
        offset: AppSizes.s,
        child: Text(
          AppConstants.appName,
          style: context.textTheme.headlineMedium,
        ),
      ),
    );
  }
}
