import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class ReportSummary extends StatelessWidget {
  const new({required this.summary, super.key});

  final String summary;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSizes.xs,
      children: [
        Text(
          LocaleKeys.report_title.tr(),
          style: context.textTheme.headlineSmall,
        ),
        Text(summary, style: context.textTheme.bodyMedium),
      ],
    );
  }
}
