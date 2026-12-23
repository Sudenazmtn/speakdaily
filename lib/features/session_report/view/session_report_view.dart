import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:speakdaily/features/session_report/widget/report_content.dart';
import 'package:speakdaily/product/components/button/app_button.dart';
import 'package:speakdaily/product/components/sheet/app_sheet.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/models/session_feedback_model.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_ratios.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';

final class SessionReportView extends StatelessWidget {
  const new({required this.feedback, super.key});

  final SessionFeedbackModel feedback;

  static Future<void> show(
    BuildContext context,
    SessionFeedbackModel feedback,
  ) => AppSheet.show<void>(
    context,
    builder: (_) => SessionReportView(feedback: feedback),
  );

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: AppRatios.reportSheetInitial,
      maxChildSize: AppRatios.reportSheetMax,
      builder: (context, scroll) => ListView(
        controller: scroll,
        padding: AppPaddings.bottomXXXL,
        children: [
          ReportContent(feedback: feedback),
          const SizedBox(height: AppSizes.xl),
          AppButton(
            label: LocaleKeys.common_done.tr(),
            onPressed: () => context.pop(),
          ),
        ],
      ),
    );
  }
}
