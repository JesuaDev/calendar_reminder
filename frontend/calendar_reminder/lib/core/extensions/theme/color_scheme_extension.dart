import 'package:calendar_reminder/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

extension ColorSchemeExtension on BuildContext {
  ColorScheme get themeColor => Theme.of(this).colorScheme;
  List<Color> get listColors => AppTheme.appsColors; 
}
