import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/conversation/cubit/conversation_cubit.dart';
import 'package:speakdaily/features/conversation/cubit/conversation_state.dart';
import 'package:speakdaily/features/conversation/mixin/conversation_flow_mixin.dart';
import 'package:speakdaily/product/components/icon/scenario_icon.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/utils/constants/app_constants.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_max_lines.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class ConversationTopBar extends StatelessWidget
    with ConversationFlowMixin {
  const new({required this.state, super.key});

  final ConversationState state;

  @override
  Widget build(BuildContext context) {
    final scenario = state.scenario;
    return Padding(
      padding: AppPaddings.horizontalXS,
      child: Row(
        spacing: AppSizes.xs,
        children: [
          IconButton(
            onPressed: () => goBack(context),
            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
            icon: const Icon(AppIcons.back),
          ),
          if (scenario != null) ...[
            ScenarioIcon(scenario: scenario, size: AppSizes.scenarioIconSmall),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    scenario.titleKey.tr(),
                    maxLines: AppMaxLines.single,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.titleMedium,
                  ),
                  Text(
                    LocaleKeys.conversation_turnCounter.tr(
                      args: [
                        scenario.level.label,
                        '${state.userTurnCount}',
                        '${AppConstants.maxUserTurnsPerSession}',
                      ],
                    ),
                    maxLines: AppMaxLines.single,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ] else
            const Spacer(),
          TextButton(
            onPressed: state.canFinish
                ? context.read<ConversationCubit>().finish
                : null,
            child: Text(LocaleKeys.conversation_finish.tr()),
          ),
        ],
      ),
    );
  }
}
