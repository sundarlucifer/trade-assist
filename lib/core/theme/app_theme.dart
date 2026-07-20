import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract class AppTheme {
  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.darkSurface,
    shadowColor: AppColors.darkOnPrimary.withValues(alpha: 0.1),
    appBarTheme: AppBarTheme(
      elevation: 0,
      backgroundColor: AppColors.darkAppBar,
      surfaceTintColor: AppColors.darkAppBar,
    ),
    textTheme: TextTheme(
      bodyMedium: TextStyle(color: AppColors.darkTextMuted),
      bodyLarge: TextStyle(color: AppColors.darkTextMuted),
    ),
    colorScheme: ColorScheme.dark(
      primary: AppColors.darkNeonGreen,
      onPrimary: AppColors.darkOnPrimary,
      primaryContainer: AppColors.darkNeonGreen.withValues(alpha: 0.1),

      tertiary: AppColors.darkBlue,
      tertiaryContainer: AppColors.darkBlue.withValues(alpha: 0.1),

      surface: AppColors.darkSurface,
      surfaceContainer: AppColors.darkCard,
      surfaceContainerLow: AppColors.darkCard.withValues(alpha: 0.6),
      surfaceContainerLowest: AppColors.darkCard.withValues(alpha: 0.4),

      onSurface: AppColors.darkTextPrimary,
      onSurfaceVariant: AppColors.darkTextMuted,

      outline: AppColors.darkBorder,
      outlineVariant: AppColors.darkBorderLow,

      error: AppColors.darkNeonError,
      errorContainer: AppColors.darkNeonError.withValues(alpha: 0.1),
    ),
  );

  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.lightSurface,
    shadowColor: AppColors.lightOnPrimary.withValues(alpha: 0.1),
    appBarTheme: AppBarTheme(
      elevation: 0,
      backgroundColor: AppColors.lightAppBar,
      surfaceTintColor: AppColors.lightAppBar,
    ),
    textTheme: TextTheme(
      bodyMedium: TextStyle(color: AppColors.lightTextMuted),
      bodyLarge: TextStyle(color: AppColors.lightTextMuted),
    ),
    colorScheme: ColorScheme.light(
      primary: AppColors.lightGreen,
      onPrimary: AppColors.lightOnPrimary,
      primaryContainer: AppColors.lightGreen.withValues(alpha: 0.1),

      tertiary: AppColors.lightBlue,
      tertiaryContainer: AppColors.lightBlue.withValues(alpha: 0.1),

      surface: AppColors.lightSurface,
      surfaceContainer: AppColors.lightCard,
      surfaceContainerLow: AppColors.lightCard.withValues(alpha: 0.8),
      surfaceContainerLowest: AppColors.lightCard.withValues(alpha: 0.6),

      onSurface: AppColors.lightTextPrimary,
      onSurfaceVariant: AppColors.lightTextMuted,

      outline: AppColors.lightBorder,
      outlineVariant: AppColors.lightBorderLow,

      error: AppColors.lightError,
      errorContainer: AppColors.lightError.withValues(alpha: 0.1),
    ),
  );
}
