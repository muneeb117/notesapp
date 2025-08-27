import '../global/function/resize.dart';
import 'app_colors.dart';
import 'text_style.dart';
import 'package:flutter/material.dart';

class TextThemes {
  static TextTheme lightTextTheme(BuildContext context) {
    return TextTheme(
      titleLarge: AppTextStyles.titleLarge.copyWith(
        color: AppColors.sufaceLight,
        fontSize: t(20),
      ),
      titleMedium: AppTextStyles.titleMedium.copyWith(
        color: AppColors.sufaceLight,
        fontSize: t(18),
      ),
      titleSmall: AppTextStyles.titleSmall.copyWith(
        color: AppColors.sufaceLight,
        fontSize: t(16),
      ),
      bodyLarge: AppTextStyles.bodyLarge.copyWith(
        color: AppColors.sufaceLight,
        fontSize: t(16),
      ),
      bodyMedium: AppTextStyles.bodyMedium.copyWith(
        color: AppColors.sufaceLight,
        fontSize: t(14),
      ),
      bodySmall: AppTextStyles.bodySmall.copyWith(
        color: AppColors.sufaceLight,
        fontSize: t(12),
      ),
      labelLarge: AppTextStyles.bodyLarge.copyWith(
        color: AppColors.hintLight,
        fontSize: t(14),
      ),
      labelMedium: AppTextStyles.bodyMedium.copyWith(
        color: AppColors.hintLight,
        fontSize: t(12),
      ),
      labelSmall: AppTextStyles.bodySmall.copyWith(
        color: AppColors.hintLight,
        fontSize: t(10),
      ),
    );
  }

  static TextTheme primaryTextTheme(BuildContext context) {
    return TextTheme(
      titleLarge: AppTextStyles.titleLarge.copyWith(
        color: AppColors.primary,
        fontSize: t(20),
      ),
      titleMedium: AppTextStyles.titleMedium.copyWith(
        color: AppColors.primary,
        fontSize: t(18),
      ),
      titleSmall: AppTextStyles.titleSmall.copyWith(
        color: AppColors.primary,
        fontSize: t(16),
      ),
      bodyLarge: AppTextStyles.bodyLarge.copyWith(
        color: AppColors.primary,
        fontSize: t(16),
      ),
      bodyMedium: AppTextStyles.bodyMedium.copyWith(
        color: AppColors.primary,
        fontSize: t(14),
      ),
      bodySmall: AppTextStyles.bodySmall.copyWith(
        color: AppColors.primary,
        fontSize: t(12),
      ),
      labelLarge: AppTextStyles.bodyLarge.copyWith(
        color: AppColors.primary.withOpacity(0.75),
        fontSize: t(14),
      ),
      labelMedium: AppTextStyles.bodyMedium.copyWith(
        color: AppColors.primary.withOpacity(0.75),
        fontSize: t(12),
      ),
      labelSmall: AppTextStyles.bodySmall.copyWith(
        color: AppColors.primary.withOpacity(0.75),
        fontSize: t(10),
      ),
    );
  }
}
