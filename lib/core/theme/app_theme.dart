import 'package:tech_nest_admin/core/theme/app_colors.dart';
import 'package:tech_nest_admin/core/theme/mode/light_theme.dart';
import 'package:flutter/material.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData get lightTheme => ThemeData(
    brightness: Brightness.light,
    primaryColor: LightTheme.colorScheme.primary,
    scaffoldBackgroundColor: LightTheme.colorScheme.surface,
    colorScheme: LightTheme.colorScheme,
    appBarTheme: LightTheme.appBarTheme,
    useMaterial3: true,
    textTheme: LightTheme.textTheme,
    elevatedButtonTheme: LightTheme.elevatedButtonTheme,
    inputDecorationTheme: LightTheme.inputDecorationTheme,
    floatingActionButtonTheme: LightTheme.floatingActionButtonTheme,
    cardTheme: LightTheme.cardTheme,
    shadowColor: AppColors.black,
    hintColor: LightTheme.colorScheme.onSurface.withValues(alpha: 0.3),
  );
}
