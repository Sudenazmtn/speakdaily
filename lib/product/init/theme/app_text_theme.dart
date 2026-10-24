import 'package:flutter/material.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_typography.dart';

abstract final class AppTextTheme {
  static TextTheme build(TextTheme base) {
    final text = base.apply(
      bodyColor: AppColors.textPrimary,
      displayColor: AppColors.textPrimary,
    );
    return text.copyWith(
      headlineMedium: text.headlineMedium?.copyWith(
        fontWeight: FontWeight.w800,
        letterSpacing: AppTypography.headlineLetterSpacing,
      ),
      headlineSmall: text.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
      titleLarge: text.titleLarge?.copyWith(fontWeight: FontWeight.w700),
      titleMedium: text.titleMedium?.copyWith(fontWeight: FontWeight.w600),
      bodyMedium: text.bodyMedium?.copyWith(
        height: AppTypography.bodyLineHeight,
      ),
      bodySmall: text.bodySmall?.copyWith(color: AppColors.textSecondary),
      labelLarge: text.labelLarge?.copyWith(fontWeight: FontWeight.w700),
      labelSmall: text.labelSmall?.copyWith(color: AppColors.textSecondary),
    );
  }
}
