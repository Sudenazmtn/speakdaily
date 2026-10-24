import 'package:flutter/material.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';

final class AppSheetShell extends StatelessWidget {
  const new({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;
    return Padding(
      padding: EdgeInsets.only(bottom: keyboard),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: AppPaddings.horizontalXL,
          child: child,
        ),
      ),
    );
  }
}
