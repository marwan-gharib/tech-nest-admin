import 'package:tech_nest_admin/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AppTextStyles {
  const AppTextStyles._();

  static TextStyle get headline => TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.primaryText,
  );

  static TextStyle get lable => TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.seconderyText,
  );

  static TextStyle get special => TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.special,
  );

  static TextStyle get hintStyle => TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.hintText,
  );

  static TextStyle get errorStyle => TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.error,
  );

  static TextStyle get buttonStyle => TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textButton,
  );

  static TextStyle get linkStyle => TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: AppColors.primary,
  );

  static TextStyle get labelLarg => TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: AppColors.black,
  );
}
