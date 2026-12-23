import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:speakdaily/product/utils/constants/app_curves.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';
import 'package:speakdaily/product/utils/constants/app_ratios.dart';

final class AppPage extends CustomTransitionPage<void> {
  new({required super.child})
    : super(
        transitionDuration: AppDurations.pageTransition,
        reverseTransitionDuration: AppDurations.pageTransitionReverse,
        transitionsBuilder: (_, animation, _, child) {
          final curved = CurvedAnimation(
            parent: animation,
            curve: AppCurves.standard,
          );
          return FadeTransition(
            opacity: curved,
            child: SlideTransition(
              position: Tween(
                begin: const Offset(0, AppRatios.pageEnterOffsetY),
                end: Offset.zero,
              ).animate(curved),
              child: child,
            ),
          );
        },
      );
}
