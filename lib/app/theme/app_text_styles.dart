import 'package:flutter/material.dart';
import 'package:kultor/app/theme/app_colors.dart';
import 'package:kultor/app/theme/app_dimensions.dart';

abstract final class AppTextStyles {
  static const TextStyle heroTitle = TextStyle(
    fontSize: AppSizes.textHero,
    fontWeight: FontWeight.bold,
    color: AppColors.primaryText,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontSize: AppSizes.textXl,
    fontWeight: FontWeight.bold,
    color: AppColors.primaryText,
  );

  static const TextStyle cardTitle = TextStyle(
    fontSize: AppSizes.textLg,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryText,
  );

  static const TextStyle body = TextStyle(
    fontSize: AppSizes.textMd,
    color: AppColors.secondaryText,
    height: 1.4,
  );

  static const TextStyle caption = TextStyle(
    fontSize: AppSizes.textSm,
    color: AppColors.secondaryText,
  );

  static const TextStyle badge = TextStyle(
    fontSize: AppSizes.textXs,
    fontWeight: FontWeight.bold,
    color: AppColors.primaryPink,
  );
}
