import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speakdaily/product/init/di/di_manager.dart';
import 'package:speakdaily/product/init/router/app_router.dart';
import 'package:speakdaily/product/init/theme/app_theme.dart';
import 'package:speakdaily/product/utils/constants/app_constants.dart';
import 'package:speakdaily/product/utils/helpers/app_messenger.dart';

final class App extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: DIManager.authCubit,
      child: MaterialApp.router(
        title: AppConstants.appName,
        debugShowCheckedModeBanner: false,
        scaffoldMessengerKey: appMessengerKey,
        theme: AppTheme.dark,
        themeMode: ThemeMode.dark,
        supportedLocales: context.supportedLocales,
        localizationsDelegates: context.localizationDelegates,
        locale: context.locale,
        routerConfig: AppRouter.config,
      ),
    );
  }
}
