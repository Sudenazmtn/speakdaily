import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/history/cubit/history_cubit.dart';
import 'package:speakdaily/features/history/cubit/history_state.dart';
import 'package:speakdaily/features/history/widget/history_empty.dart';
import 'package:speakdaily/features/history/widget/history_list.dart';
import 'package:speakdaily/features/history/widget/history_top_bar.dart';
import 'package:speakdaily/product/components/background/aurora_background.dart';
import 'package:speakdaily/product/components/feedback/app_loading_indicator.dart';
import 'package:speakdaily/product/components/feedback/error_retry.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/utils/enums/view_status.dart';

final class HistoryView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => HistoryCubit()..load().ignore(),
    child: const _HistoryBody(),
  );
}

final class _HistoryBody extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AuroraBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              const HistoryTopBar(),
              Expanded(
                child: BlocBuilder<HistoryCubit, HistoryState>(
                  builder: (context, state) => switch (state.status) {
                    ViewStatus.initial ||
                    ViewStatus.loading => const AppLoadingIndicator(),
                    ViewStatus.failure => ErrorRetry(
                      message:
                          state.errorMessage ?? LocaleKeys.errors_unknown.tr(),
                      onRetry: context.read<HistoryCubit>().load,
                    ),
                    ViewStatus.success when state.sessions.isEmpty =>
                      const HistoryEmpty(),
                    ViewStatus.success => HistoryList(sessions: state.sessions),
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
