import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:speakdaily/product/components/widgets/account_avatar.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/models/app_user_model.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

final class AccountHeader extends StatelessWidget {
  const new({required this.user, super.key});

  final AppUserModel? user;

  @override
  Widget build(BuildContext context) {
    final user = this.user;
    final isGuest = user?.isGuest ?? true;
    final name = isGuest
        ? LocaleKeys.account_guestName.tr()
        : user?.displayName ?? user?.email ?? '';
    final subtitle = isGuest
        ? LocaleKeys.account_guestSubtitle.tr()
        : user?.email ?? '';
    return Column(
      spacing: AppSizes.s,
      children: [
        AccountAvatar(user: user, size: AppSizes.boxM),
        Text(name, style: context.textTheme.headlineSmall),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: context.textTheme.bodySmall,
        ),
      ],
    );
  }
}
