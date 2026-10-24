import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:speakdaily/features/session_report/widget/report_item_card.dart';
import 'package:speakdaily/features/session_report/widget/report_section_header.dart';
import 'package:speakdaily/product/components/animation/fade_slide_in.dart';
import 'package:speakdaily/product/components/button/app_button.dart';
import 'package:speakdaily/product/components/sheet/app_sheet.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/models/session_feedback_model.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_ratios.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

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
          _ReportContent(feedback: feedback),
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

final class _ReportContent extends StatelessWidget {
  const new({required this.feedback});

  final SessionFeedbackModel feedback;

  @override
  Widget build(BuildContext context) {
    final sections = _sections(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (index, section) in sections.indexed)
          FadeSlideIn(
            delay: AppDurations.staggerStep * index,
            child: section,
          ),
      ],
    );
  }

  List<Widget> _sections(BuildContext context) => [
    Text(LocaleKeys.report_title.tr(), style: context.textTheme.headlineSmall),
    Padding(
      padding: AppPaddings.topXS,
      child: Text(feedback.summary, style: context.textTheme.bodyMedium),
    ),
    if (feedback.grammarMistakes.isNotEmpty) ...[
      ReportSectionHeader(
        title: LocaleKeys.report_grammar.tr(),
        icon: AppIcons.grammar,
        color: AppColors.pink,
      ),
      for (final mistake in feedback.grammarMistakes)
        ReportItemCard(
          headline: mistake.original,
          highlight: mistake.correction,
          detail: mistake.explanation,
          strikeHeadline: true,
        ),
    ],
    if (feedback.naturalAlternatives.isNotEmpty) ...[
      ReportSectionHeader(
        title: LocaleKeys.report_alternatives.tr(),
        icon: AppIcons.sparkle,
        color: AppColors.violet,
      ),
      for (final item in feedback.naturalAlternatives)
        ReportItemCard(headline: item.original, highlight: item.alternative),
    ],
    if (feedback.vocabulary.isNotEmpty) ...[
      ReportSectionHeader(
        title: LocaleKeys.report_vocabulary.tr(),
        icon: AppIcons.vocabulary,
        color: AppColors.cyan,
      ),
      for (final word in feedback.vocabulary)
        ReportItemCard(
          headline: word.word,
          highlight: word.meaning,
          detail: word.example,
        ),
    ],
    if (feedback.practiceTips.isNotEmpty) ...[
      ReportSectionHeader(
        title: LocaleKeys.report_tips.tr(),
        icon: AppIcons.tips,
        color: AppColors.amber,
      ),
      for (final tip in feedback.practiceTips)
        Padding(
          padding: AppPaddings.bottomXS,
          child: Text('•  $tip', style: context.textTheme.bodyMedium),
        ),
    ],
  ];
}
