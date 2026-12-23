import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/features/home/cubit/home_cubit.dart';
import 'package:speakdaily/product/init/router/app_routes.dart';
import 'package:speakdaily/product/models/scenario_model.dart';

mixin HomeNavigationMixin on StatelessWidget {
  Future<void> openScenario(
    BuildContext context,
    ScenarioModel scenario,
  ) async {
    final cubit = context.read<HomeCubit>();
    final changed = await ConversationRoute(scenario.id).push<bool>(context);
    if (changed ?? false) await cubit.load(refresh: true);
  }
}
