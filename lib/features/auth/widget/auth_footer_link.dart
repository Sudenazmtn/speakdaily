import 'package:flutter/material.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class AuthFooterLink extends StatelessWidget {
  const new({
    required this.question,
    required this.action,
    required this.onTap,
    super.key,
  });

  final String question;
  final String action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(question, style: context.textTheme.bodySmall),
        TextButton(onPressed: onTap, child: Text(action)),
      ],
    );
  }
}
