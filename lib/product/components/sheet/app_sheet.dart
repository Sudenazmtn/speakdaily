import 'package:flutter/material.dart';
import 'package:speakdaily/product/components/sheet/app_sheet_shell.dart';

abstract final class AppSheet {
  static Future<T?> show<T>(
    BuildContext context, {
    required WidgetBuilder builder,
    bool isDismissible = true,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      isDismissible: isDismissible,
      builder: (sheetContext) => AppSheetShell(child: builder(sheetContext)),
    );
  }
}
