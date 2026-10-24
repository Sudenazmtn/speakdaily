import 'package:flutter/material.dart';

extension ContextExt on BuildContext {
  double get width => MediaQuery.sizeOf(this).width;

  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => Theme.of(this).textTheme;
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
}
