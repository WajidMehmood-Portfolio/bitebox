// lib/core/theme/app_text_styles.dart

import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Application text styles with modern typography
class AppTextStyles {
  // Private constructor to prevent instantiation
  AppTextStyles._();

  // Font Families
  static const String inter = 'Inter';
  static const String poppins = 'Poppins';
  static const String roboto = 'Roboto';

  // Display styles (large, headline text)
  static TextStyle get displayLarge => const TextStyle(
        fontFamily: poppins,
        fontSize: 57,
        fontWeight: FontWeight.w700,
        height: 1.12,
        letterSpacing: -0.25,
        color: AppColors.onBackground,
      );

  static TextStyle get displayMedium => const TextStyle(
        fontFamily: poppins,
        fontSize: 45,
        fontWeight: FontWeight.w600,
        height: 1.16,
        letterSpacing: 0,
        color: AppColors.onBackground,
      );

  static TextStyle get displaySmall => const TextStyle(
        fontFamily: poppins,
        fontSize: 36,
        fontWeight: FontWeight.w600,
        height: 1.22,
        letterSpacing: 0,
        color: AppColors.onBackground,
      );

  // Headline styles
  static TextStyle get headlineLarge => const TextStyle(
        fontFamily: inter,
        fontSize: 32,
        fontWeight: FontWeight.w700,
        height: 1.25,
        letterSpacing: 0,
        color: AppColors.onBackground,
      );

  static TextStyle get headlineMedium => const TextStyle(
        fontFamily: inter,
        fontSize: 28,
        fontWeight: FontWeight.w600,
        height: 1.29,
        letterSpacing: 0,
        color: AppColors.onBackground,
      );

  static TextStyle get headlineSmall => const TextStyle(
        fontFamily: inter,
        fontSize: 24,
        fontWeight: FontWeight.w600,
        height: 1.33,
        letterSpacing: 0,
        color: AppColors.onBackground,
      );

  // Title styles
  static TextStyle get titleLarge => const TextStyle(
        fontFamily: inter,
        fontSize: 22,
        fontWeight: FontWeight.w600,
        height: 1.27,
        letterSpacing: 0,
        color: AppColors.onBackground,
      );

  static TextStyle get titleMedium => const TextStyle(
        fontFamily: inter,
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.5,
        letterSpacing: 0.15,
        color: AppColors.onBackground,
      );

  static TextStyle get titleSmall => const TextStyle(
        fontFamily: inter,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.43,
        letterSpacing: 0.1,
        color: AppColors.onBackground,
      );

  // Body styles
  static TextStyle get bodyLarge => const TextStyle(
        fontFamily: roboto,
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.5,
        letterSpacing: 0.15,
        color: AppColors.onBackground,
      );

  static TextStyle get bodyMedium => const TextStyle(
        fontFamily: roboto,
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.43,
        letterSpacing: 0.25,
        color: AppColors.onBackground,
      );

  static TextStyle get bodySmall => const TextStyle(
        fontFamily: roboto,
        fontSize: 12,
        fontWeight: FontWeight.w400,
        height: 1.33,
        letterSpacing: 0.4,
        color: AppColors.onSurfaceVariant,
      );

  // Label styles
  static TextStyle get labelLarge => const TextStyle(
        fontFamily: inter,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.43,
        letterSpacing: 0.1,
        color: AppColors.onBackground,
      );

  static TextStyle get labelMedium => const TextStyle(
        fontFamily: inter,
        fontSize: 12,
        fontWeight: FontWeight.w600,
        height: 1.33,
        letterSpacing: 0.5,
        color: AppColors.onSurfaceVariant,
      );

  static TextStyle get labelSmall => const TextStyle(
        fontFamily: inter,
        fontSize: 11,
        fontWeight: FontWeight.w600,
        height: 1.45,
        letterSpacing: 0.5,
        color: AppColors.onSurfaceVariant,
      );

  // Special Styles for Splash Screen
  static TextStyle get splashTitle => const TextStyle(
        fontFamily: poppins,
        fontSize: 42,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
        height: 1.2,
        color: AppColors.primary,
      );

  static TextStyle get splashSubtitle => const TextStyle(
        fontFamily: inter,
        fontSize: 14,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
        height: 1.4,
        color: AppColors.white,
      );

  static TextStyle get caption => const TextStyle(
        fontFamily: roboto,
        fontSize: 11,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.4,
        height: 1.4,
        color: AppColors.gray500,
      );

  static TextStyle get buttonLarge => const TextStyle(
        fontFamily: inter,
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.3,
        height: 1.2,
        color: AppColors.onPrimary,
      );

  static TextStyle get buttonMedium => const TextStyle(
        fontFamily: inter,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.3,
        height: 1.2,
        color: AppColors.onPrimary,
      );

  static TextStyle get buttonSmall => const TextStyle(
        fontFamily: inter,
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.3,
        height: 1.2,
        color: AppColors.onPrimary,
      );

  // Custom styles for specific use cases
  static TextStyle get buttonText => titleMedium.copyWith(
        color: AppColors.onPrimary,
      );

  static TextStyle get errorText => bodyMedium.copyWith(
        color: AppColors.error,
      );

  static TextStyle get hintText => bodyMedium.copyWith(
        color: AppColors.onSurfaceVariant,
      );

  static TextStyle get disabledText => bodyMedium.copyWith(
        color: AppColors.gray400,
      );
}