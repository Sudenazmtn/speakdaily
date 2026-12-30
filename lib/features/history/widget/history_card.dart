import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:speakdaily/features/session_report/view/session_report_view.dart';
import 'package:speakdaily/product/components/card/glass_card.dart';
import 'package:speakdaily/product/components/chip/app_chip.dart';
import 'package:speakdaily/product/components/icon/scenario_icon.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/models/session_record_model.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';
import 'package:speakdaily/product/utils/formatters/app_date_format.dart';

final class HistoryCard extends StatelessWidget {
  const new({required this.session, super.key});

  final SessionRecordModel session;

  @override
  Widget build(BuildContext context) {
    final scenario = session.scenario;
    final feedback = session.feedback;
    return GlassCard(
      onTap: feedback == null
          ? null
          : () => SessionReportView.show(context, feedback),
      child: Row(
        spacing: AppSizes.m,
        children: [
          if (scenario != null)
            HeroMode(enabled: false, child: ScenarioIcon(scenario: scenario)),
          Expanded(child: _HistoryInfo(session: session)),
          if (feedback != null)
            const Icon(AppIcons.chevronRight, color: AppColors.textMuted),
        ],
      ),
    );
  }
}

final class _HistoryInfo extends StatelessWidget {
  const new({required this.session});

  final SessionRecordModel session;

  @override
  Widget build(BuildContext context) {
    final titleKey =
        session.scenario?.titleKey ?? LocaleKeys.history_unknownScenario;
    final completedAt = session.completedAt;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSizes.xxxs,
      children: [
        Text(titleKey.tr(), style: context.textTheme.titleMedium),
        if (completedAt != null)
          Text(
            completedAt.shortDateTime(context),
            style: context.textTheme.bodySmall,
          ),
        Padding(
          padding: AppPaddings.topXXS,
          child: Wrap(
            spacing: AppSizes.xs,
            runSpacing: AppSizes.xxs,
            children: [
              if (session.level.isNotEmpty) AppChip(label: session.level),
              AppChip(
                label: LocaleKeys.home_minutes.tr(args: ['${session.minutes}']),
                icon: AppIcons.schedule,
              ),
              AppChip(
                label: LocaleKeys.history_turns.tr(
                  args: ['${session.turnCount}'],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
