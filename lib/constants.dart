import 'package:flutter/material.dart';

/// =======================
/// COLORS
/// =======================
class AppColors {
  // Brand Colors
  static const Color primary = Color(0xFFFF6B00);       // Vibrant orange
  static const Color primaryDark = Color(0xFFE65100);   // Deep orange
  static const Color secondary = Color(0xFFFFA726);     // Soft orange accent

  // Background Colors
  static const Color background = Color(0xFFFFF5EC);    // Warm light background
  static const Color surface = Color(0xFFFFFFFF);       // Card / container color
  static const Color border = Color(0xFFFFD8C2);        // Soft orange border

  // Text Colors
  static const Color textPrimary = Color(0xFF1C1C1C);   // Near black
  static const Color textSecondary = Color(0xFF6B6B6B); // Muted grey
  static const Color textLight = Color(0xFFFFFFFF);     // White text

  // Status Colors
  static const Color success = Color(0xFF2ECC71);       // Green
  static const Color warning = Color(0xFFFF9800);       // Orange warning
  static const Color error = Color(0xFFE53935);         // Red

  // Extra UI
  static const Color shadow = Color(0x1A000000);        // Soft shadow
}

/// =======================
/// SPACING & SIZES
/// =======================
class AppSizes {
  // Padding & margin
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;

  // Border radius
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 14.0;
  static const double radiusLarge = 22.0;

  // Icon sizes
  static const double iconSmall = 18.0;
  static const double iconMedium = 24.0;
  static const double iconLarge = 32.0;

  // Font sizes
  static const double textSmall = 12.0;
  static const double textMedium = 16.0;
  static const double textLarge = 20.0;
  static const double textHeading = 26.0;
}

/// =======================
/// FONTS
/// =======================
class AppFonts {
  static const String primaryFont = 'PlaywriteNZBasic';
}

/// =======================
/// SHADOWS
/// =======================
class AppShadows {
  static const BoxShadow softShadow = BoxShadow(
    color: AppColors.shadow,
    blurRadius: 10,
    offset: Offset(0, 4),
  );
}

/// =======================
/// GRADIENTS (Optional UI Boost)
/// =======================
class AppGradients {
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [
      AppColors.primary,
      AppColors.secondary,
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
