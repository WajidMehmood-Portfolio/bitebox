// lib/core/theme/app_colors.dart

import 'package:flutter/material.dart';

/// Application color palette following Material 3 design guidelines
/// with modern 2026 color trends
class AppColors {
  // Private constructor to prevent instantiation
  AppColors._();

  // Primary colors - Warm Orange theme for food delivery
  static const Color primary = Color(0xFFFF6B35);
  static const Color primaryLight = Color(0xFFFF8A5C);
  static const Color primaryDark = Color(0xFFE55A2B);
  static const Color primaryContainer = Color(0xFFFFE8E0);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onPrimaryContainer = Color(0xFF4A1A0A);

  // Secondary colors - Purple accent
  static const Color secondary = Color(0xFF6C63FF);
  static const Color secondaryLight = Color(0xFF8A82FF);
  static const Color secondaryDark = Color(0xFF5A52E6);
  static const Color secondaryContainer = Color(0xFFE8E6FF);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color onSecondaryContainer = Color(0xFF1A153A);

  // Tertiary colors - Warm accent
  static const Color tertiary = Color(0xFFFF0083);
  static const Color tertiaryContainer = Color(0xFFFFD8E4);
  static const Color onTertiary = Color(0xFFFFFFFF);
  static const Color onTertiaryContainer = Color(0xFF390009);

  // Background and surface colors
  static const Color background = Color(0xFFF8F9FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF0F0F5);
  static const Color onBackground = Color(0xFF1C1B1F);
  static const Color onSurface = Color(0xFF1C1B1F);
  static const Color onSurfaceVariant = Color(0xFF49454E);

  // Error colors
  static const Color error = Color(0xFFE74C3C);
  static const Color errorContainer = Color(0xFFFFE8E6);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color onErrorContainer = Color(0xFF3E0A0A);

  // Success colors
  static const Color success = Color(0xFF2ECC71);
  static const Color successContainer = Color(0xFFE6F9F0);
  static const Color onSuccess = Color(0xFFFFFFFF);
  static const Color onSuccessContainer = Color(0xFF0A2E1A);

  // Warning colors
  static const Color warning = Color(0xFFF1C40F);
  static const Color warningContainer = Color(0xFFFFF8E6);
  static const Color onWarning = Color(0xFF1A1A0A);
  static const Color onWarningContainer = Color(0xFF3E320A);

  // Info colors
  static const Color info = Color(0xFF3498DB);
  static const Color infoContainer = Color(0xFFE6F2FA);
  static const Color onInfo = Color(0xFFFFFFFF);
  static const Color onInfoContainer = Color(0xFF0A1A2E);

  // Neutral/Gray colors
  static const Color gray50 = Color(0xFFFAFAFA);
  static const Color gray100 = Color(0xFFF5F5F5);
  static const Color gray200 = Color(0xFFEEEEEE);
  static const Color gray300 = Color(0xFFE0E0E0);
  static const Color gray400 = Color(0xFFBDBDBD);
  static const Color gray500 = Color(0xFF9E9E9E);
  static const Color gray600 = Color(0xFF757575);
  static const Color gray700 = Color(0xFF616161);
  static const Color gray800 = Color(0xFF424242);
  static const Color gray900 = Color(0xFF212121);

  // Dark Mode Colors - Tokyo Night Palette
  static const Color darkBackground = Color(0xFF1A1B26);
  static const Color darkSurface = Color(0xFF24283B);
  static const Color darkSurface2 = Color(0xFF2D3A4A);
  static const Color darkSurfaceVariant = Color(0xFF3D4A5A);
  static const Color darkText = Color(0xFFC0CAF5);
  static const Color darkTextSecondary = Color(0xFF7A88B3);
  static const Color darkTextHint = Color(0xFF4A5883);

  // Transparent variants
  static const Color transparent = Color(0x00000000);
  static const Color black = Color(0xFF000000);
  static const Color white = Color(0xFFFFFFFF);

  // Overlay colors
  static const Color overlay10 = Color(0x1A000000);
  static const Color overlay20 = Color(0x33000000);
  static const Color overlay30 = Color(0x4D000000);
  static const Color overlay40 = Color(0x66000000);
  static const Color overlay50 = Color(0x80000000);

  // Gradients
  static LinearGradient get primaryGradient => const LinearGradient(
        colors: [Color(0xFFFF6B35), Color(0xFFFF8A5C)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );

  static LinearGradient get secondaryGradient => const LinearGradient(
        colors: [Color(0xFF6C63FF), Color(0xFF8A82FF)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );

  static LinearGradient get logoGradient => const LinearGradient(
        colors: [Color(0xFFFF6B35), Color(0xFF6C63FF)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );

  static LinearGradient get splashGradientLight => const LinearGradient(
        colors: [Color(0xFFF8F9FA), Color(0xFFFFFFFF)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      );

  static LinearGradient get splashGradientDark => const LinearGradient(
        colors: [Color(0xFF1A1B26), Color(0xFF24283B)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      );

  static LinearGradient get cardGradient => const LinearGradient(
        colors: [Color(0xFFFFFFFF), Color(0xFFF8F9FA)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
}
// Convenience extension to mimic previous withValues(alpha:) usages
extension ColorWithValues on Color {
  /// Allows calling color.withValues(alpha: 0.5) — maps to withOpacity
  Color withValues({double alpha = 1.0}) => withValues(alpha: alpha);
}
