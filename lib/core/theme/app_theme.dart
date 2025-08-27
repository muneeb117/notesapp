import 'app_colors.dart';
import 'text_style.dart';
import 'text_theme.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightTheme(BuildContext context) {
    return ThemeData(
      brightness: Brightness.light,
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: AppColors.backgroundLight,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
      ),
      fontFamily: AppTextStyles.fontFamily,
      splashColor: AppColors.splashColor,
      primaryColor: AppColors.primary,
      primarySwatch: AppColors.primarySwatch,
      hintColor: AppColors.hintLight,
      cardColor: AppColors.cardBackground,
      scaffoldBackgroundColor: AppColors.backgroundLight,
      textTheme: TextThemes.lightTextTheme(context),
      primaryTextTheme: TextThemes.primaryTextTheme(context),
      disabledColor: AppColors.disableLight,
      appBarTheme: AppBarTheme(
        elevation: 0,
        backgroundColor: AppColors.backgroundLight,
        titleTextStyle: AppTextStyles.titleLarge,
      ),
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        error: AppColors.red,
        scrim: AppColors.sufaceLight,
        tertiary: AppColors.textField,
      ),
    );
  }
}
