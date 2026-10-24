import 'package:flutter/material.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_icon_sizes.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/helpers/app_messenger.dart';

enum AppSnackBarType { info, success, error }

abstract final class AppSnackBar {
  static void info(String message) => show(message);

  static void success(String message) =>
      show(message, type: AppSnackBarType.success);

  static void error(String message) =>
      show(message, type: AppSnackBarType.error);

  static void show(
    String message, {
    AppSnackBarType type = AppSnackBarType.info,
  }) {
    final messenger = appMessengerKey.currentState;
    if (messenger == null) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: _SnackBarContent(message: message, type: type),
          backgroundColor: switch (type) {
            AppSnackBarType.info => AppColors.surfaceHigh,
            AppSnackBarType.success => AppColors.green,
            AppSnackBarType.error => AppColors.red,
          },
        ),
      );
  }
}

final class _SnackBarContent extends StatelessWidget {
  const new({required this.message, required this.type});

  final String message;
  final AppSnackBarType type;

  @override
  Widget build(BuildContext context) {
    final icon = switch (type) {
      AppSnackBarType.info => null,
      AppSnackBarType.success => AppIcons.success,
      AppSnackBarType.error => AppIcons.error,
    };
    if (icon == null) return Text(message);
    return Row(
      spacing: AppSizes.xs,
      children: [
        Icon(icon, color: AppColors.white, size: AppIconSizes.l),
        Expanded(child: Text(message)),
      ],
    );
  }
}
