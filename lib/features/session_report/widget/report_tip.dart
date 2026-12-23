import 'package:flutter/material.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_symbols.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class ReportTip extends StatelessWidget {
  const new({required this.tip, super.key});

  final String tip;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPaddings.bottomXS,
      child: Text(
        '${AppSymbols.bullet}$tip',
        style: context.textTheme.bodyMedium,
      ),
    );
  }
}
