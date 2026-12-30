import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/init/router/app_routes.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class HistoryTopBar extends StatelessWidget {
  const new({super.key});

  void _goBack(BuildContext context) =>
      context.canPop() ? context.pop() : const HomeRoute().go(context);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPaddings.horizontalXL,
      child: Row(
        children: [
          IconButton(
            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
            onPressed: () => _goBack(context),
            icon: const Icon(AppIcons.back),
          ),
          Expanded(
            child: Text(
              LocaleKeys.history_title.tr(),
              style: context.textTheme.titleLarge,
            ),
          ),
        ],
      ),
    );
  }
}
