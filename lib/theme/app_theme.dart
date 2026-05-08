// THEME LOCK: dark — source: user prompt ("Modern and dark (dark mode, sleek UI)")
// Scaffold.backgroundColor = AppTheme.backgroundDark — ALL screens

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Brand colors
  static const Color primary = Color(0xFF4A90D9);
  static const Color primaryContainer = Color(0xFF1A3A5C);
  static const Color secondary = Color(0xFF5B6CF0);
  static const Color secondaryContainer = Color(0xFF1E2260);

  // Semantic colors
  static const Color success = Color(0xFF2ECC8A);
  static const Color successContainer = Color(0xFF0D3D28);
  static const Color warning = Color(0xFFF0A500);
  static const Color warningContainer = Color(0xFF3D2A00);
  static const Color errorColor = Color(0xFFE85D5D);
  static const Color errorContainer = Color(0xFF3D1010);

  // Dark surfaces
  static const Color backgroundDark = Color(0xFF0F1120);
  static const Color surfaceDark = Color(0xFF1A1D2E);
  static const Color surfaceVariantDark = Color(0xFF222640);
  static const Color cardDark = Color(0xFF1E2235);

  // Text
  static const Color textPrimary = Color(0xFFF0F2FF);
  static const Color textSecondary = Color(0xFFB0B8D8);
  static const Color textMuted = Color(0xFF8A90B0);

  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.light(
      primary: primary,
      onPrimary: Colors.white,
      primaryContainer: const Color(0xFFD6E8FF),
      secondary: secondary,
      onSecondary: Colors.white,
      surface: const Color(0xFFF5F7FF),
      onSurface: const Color(0xFF1A1A2E),
      error: errorColor,
      onError: Colors.white,
      outline: const Color(0xFFCCCCDD),
      outlineVariant: const Color(0xFFEEEEFF),
    ),
    scaffoldBackgroundColor: const Color(0xFFF0F2FF),
    textTheme: GoogleFonts.ibmPlexSansTextTheme().apply(
      bodyColor: const Color(0xFF1A1A2E),
      displayColor: const Color(0xFF1A1A2E),
    ),
  );

  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.dark(
      primary: primary,
      onPrimary: Colors.white,
      primaryContainer: primaryContainer,
      onPrimaryContainer: const Color(0xFFD6EEFF),
      secondary: secondary,
      onSecondary: Colors.white,
      secondaryContainer: secondaryContainer,
      onSecondaryContainer: const Color(0xFFD0D4FF),
      surface: surfaceDark,
      onSurface: textPrimary,
      surfaceContainerHighest: surfaceVariantDark,
      error: errorColor,
      onError: Colors.white,
      outline: const Color(0xFF3A3F5C),
      outlineVariant: const Color(0xFF2A2F45),
      inverseSurface: const Color(0xFFE8EAFF),
      onInverseSurface: const Color(0xFF1A1D2E),
    ),
    scaffoldBackgroundColor: backgroundDark,
    textTheme: GoogleFonts.ibmPlexSansTextTheme().apply(
      bodyColor: textPrimary,
      displayColor: textPrimary,
    ),
    appBarTheme: const AppBarThemeData(
      backgroundColor: Colors.transparent,
      elevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle.light,
      iconTheme: IconThemeData(color: textPrimary),
    ),
    cardTheme: CardThemeData(
      color: cardDark,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
    ),
    inputDecorationTheme: InputDecorationThemeData(
      filled: true,
      fillColor: surfaceVariantDark,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFF3A3F5C)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFF3A3F5C)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: primary, width: 1.5),
      ),
      labelStyle: const TextStyle(color: textMuted),
      hintStyle: const TextStyle(color: textMuted),
    ),
    dividerTheme: const DividerThemeData(
      color: Color(0xFF2A2F45),
      thickness: 1,
    ),
    iconTheme: const IconThemeData(color: textPrimary),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: surfaceDark,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: surfaceVariantDark,
      selectedColor: primaryContainer,
      labelStyle: const TextStyle(color: textPrimary, fontSize: 13),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      side: const BorderSide(color: Color(0xFF3A3F5C)),
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: primary,
      inactiveTrackColor: surfaceVariantDark,
      thumbColor: primary,
      overlayColor: primary.withAlpha(30),
      trackHeight: 4,
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: primary,
      linearTrackColor: surfaceVariantDark,
    ),
  );

  // Custom gradient helpers
  static LinearGradient get primaryGradient => const LinearGradient(
    colors: [Color(0xFF4A90D9), Color(0xFF5B6CF0)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient get successGradient => const LinearGradient(
    colors: [Color(0xFF2ECC8A), Color(0xFF1AA870)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient get warningGradient => const LinearGradient(
    colors: [Color(0xFFF0A500), Color(0xFFD4880A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient get errorGradient => const LinearGradient(
    colors: [Color(0xFFE85D5D), Color(0xFFC43A3A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static BoxShadow get cardShadow => BoxShadow(
    color: Colors.black.withAlpha(60),
    blurRadius: 20,
    offset: const Offset(0, 8),
    spreadRadius: 0,
  );

  static BoxShadow get glowShadow => BoxShadow(
    color: primary.withAlpha(60),
    blurRadius: 24,
    offset: const Offset(0, 4),
    spreadRadius: 0,
  );
}