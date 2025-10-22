import 'package:flutter/material.dart';
import 'package:palindromapp/core/theme/app_colors.dart';
import 'package:palindromapp/core/theme/text_styles.dart';
import 'package:palindromapp/core/theme/button_styles.dart';

final ThemeData appTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryColor),
  useMaterial3: true, // Habilitar Material 3
  scaffoldBackgroundColor: Colors.white,
  appBarTheme: AppBarTheme(
    backgroundColor: AppColors.primaryColor,
    foregroundColor: Colors.white,
    titleTextStyle: AppTextStyles.resultText.copyWith(color: Colors.white),
  ),
  textTheme: const TextTheme(
    bodyLarge: AppTextStyles.inputLabel,
    bodyMedium: AppTextStyles.inputLabel,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: AppButtonStyles.elevatedButtonStyle,
  ),
);