import 'package:tech_nest_admin/core/theme/app_colors.dart';
import 'package:tech_nest_admin/core/theme/app_text_styles.dart';
import 'package:tech_nest_admin/core/theme/mode/light_theme.dart';
import 'package:flutter/material.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData get lightTheme => ThemeData(
    brightness: Brightness.light,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.screenBackground,
      centerTitle: true,
      titleTextStyle: AppTextStyles.headline,
    ),
    scaffoldBackgroundColor: AppColors.screenBackground,
    useMaterial3: true,
    elevatedButtonTheme: LightTheme.elevatedButtonTheme,
    inputDecorationTheme: LightTheme.inputDecorationTheme,
    floatingActionButtonTheme: LightTheme.floatingActionButtonTheme,
  );
}
