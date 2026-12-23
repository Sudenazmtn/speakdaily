import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:speakdaily/product/components/button/app_button.dart';
import 'package:speakdaily/product/components/sheet/app_sheet.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

enum LeaveSessionChoice { finish, leave }

final class LeaveSessionSheet extends StatelessWidget {
  const new({required this.canFinish, super.key});

  final bool canFinish;

  static Future<LeaveSessionChoice?> show(
    BuildContext context, {
    required bool canFinish,
  }) => AppSheet.show<LeaveSessionChoice>(
    context,
    builder: (_) => LeaveSessionSheet(canFinish: canFinish),
  );

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: AppPaddings.bottomXXXL,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSizes.s,
        children: [
          Text(
            LocaleKeys.conversation_leaveTitle.tr(),
            style: context.textTheme.titleLarge,
          ),
          Text(
            LocaleKeys.conversation_leaveBody.tr(),
            style: context.textTheme.bodyMedium,
          ),
          if (canFinish)
            AppButton(
              label: LocaleKeys.conversation_leaveFinish.tr(),
              onPressed: () => context.pop(LeaveSessionChoice.finish),
            ),
          AppButton(
            label: LocaleKeys.conversation_leaveConfirm.tr(),
            variant: AppButtonVariant.secondary,
            onPressed: () => context.pop(LeaveSessionChoice.leave),
          ),
          TextButton(
            onPressed: () => context.pop(),
            child: Text(LocaleKeys.conversation_leaveStay.tr()),
          ),
        ],
      ),
    );
  }
}
