import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:speakdaily/features/session_report/widget/report_item_card.dart';
import 'package:speakdaily/features/session_report/widget/report_section.dart';
import 'package:speakdaily/features/session_report/widget/report_summary.dart';
import 'package:speakdaily/features/session_report/widget/report_tip.dart';
import 'package:speakdaily/product/components/animation/fade_slide_in.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/models/session_feedback_model.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';

final class ReportContent extends StatelessWidget {
  const new({required this.feedback, super.key});

  final SessionFeedbackModel feedback;

  @override
  Widget build(BuildContext context) {
    final sections = [
      ReportSummary(summary: feedback.summary),
      ReportSection(
        title: LocaleKeys.report_grammar.tr(),
        icon: AppIcons.grammar,
        color: AppColors.pink,
        children: [
          for (final mistake in feedback.grammarMistakes)
            ReportItemCard(
              headline: mistake.original,
              highlight: mistake.correction,
              detail: mistake.explanation,
              strikeHeadline: true,
            ),
        ],
      ),
      ReportSection(
        title: LocaleKeys.report_alternatives.tr(),
        icon: AppIcons.sparkle,
        color: AppColors.violet,
        children: [
          for (final item in feedback.naturalAlternatives)
            ReportItemCard(
              headline: item.original,
              highlight: item.alternative,
            ),
        ],
      ),
      ReportSection(
        title: LocaleKeys.report_vocabulary.tr(),
        icon: AppIcons.vocabulary,
        color: AppColors.cyan,
        children: [
          for (final word in feedback.vocabulary)
            ReportItemCard(
              headline: word.word,
              highlight: word.meaning,
              detail: word.example,
            ),
        ],
      ),
      ReportSection(
        title: LocaleKeys.report_tips.tr(),
        icon: AppIcons.tips,
        color: AppColors.amber,
        children: [
          for (final tip in feedback.practiceTips) ReportTip(tip: tip),
        ],
      ),
    ];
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
}
