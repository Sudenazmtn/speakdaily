import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/auth/cubit/auth_cubit.dart';
import 'package:speakdaily/features/home/cubit/home_cubit.dart';
import 'package:speakdaily/features/home/cubit/home_state.dart';
import 'package:speakdaily/features/home/widget/home_content.dart';
import 'package:speakdaily/product/components/background/aurora_background.dart';
import 'package:speakdaily/product/components/feedback/app_loading_indicator.dart';
import 'package:speakdaily/product/components/feedback/error_retry.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/utils/enums/view_status.dart';

final class HomeView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final userId = context.select<AuthCubit, String?>(
      (cubit) => cubit.state.user?.uid,
    );
    return BlocProvider(
      key: ValueKey(userId),
      create: (_) => HomeCubit()..load().ignore(),
      child: const _HomeBody(),
    );
  }
}

final class _HomeBody extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AuroraBackground(
        child: SafeArea(
          bottom: false,
          child: BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) => switch (state.status) {
              ViewStatus.initial ||
              ViewStatus.loading => const AppLoadingIndicator(),
              ViewStatus.failure => ErrorRetry(
                message: state.errorMessage ?? LocaleKeys.errors_unknown.tr(),
                onRetry: context.read<HomeCubit>().load,
              ),
              ViewStatus.success => HomeContent(state: state),
            },
          ),
        ),
      ),
    );
  }
}
