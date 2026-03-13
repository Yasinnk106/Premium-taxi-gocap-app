import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:taxi_service/core/theme/app_palette.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData get dark {
    final base = ThemeData(
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: AppPalette.primary,
        secondary: AppPalette.primary,
        surface: AppPalette.surface,
        error: AppPalette.danger,
      ),
      scaffoldBackgroundColor: AppPalette.background,
      canvasColor: AppPalette.background,
      useMaterial3: true,
    );

    final textTheme = GoogleFonts.manropeTextTheme(base.textTheme).copyWith(
      headlineLarge: GoogleFonts.manrope(
        fontSize: 42,
        fontWeight: FontWeight.w800,
        height: 0.98,
        letterSpacing: -0.9,
        color: AppPalette.ink,
      ),
      headlineMedium: GoogleFonts.manrope(
        fontSize: 31,
        fontWeight: FontWeight.w700,
        height: 1.02,
        letterSpacing: -0.6,
        color: AppPalette.ink,
      ),
      titleLarge: GoogleFonts.manrope(
        fontSize: 21,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
        color: AppPalette.ink,
      ),
      titleMedium: GoogleFonts.manrope(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.2,
        color: AppPalette.ink,
      ),
      bodyLarge: GoogleFonts.manrope(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        height: 1.45,
        color: AppPalette.ink,
      ),
      bodyMedium: GoogleFonts.manrope(
        fontSize: 13.5,
        fontWeight: FontWeight.w600,
        height: 1.45,
        color: AppPalette.muted,
      ),
      bodySmall: GoogleFonts.manrope(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.24,
        color: AppPalette.muted,
      ),
      labelLarge: GoogleFonts.manrope(
        fontSize: 14,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.1,
        color: AppPalette.background,
      ),
    );

    return base.copyWith(
      textTheme: textTheme,
      cardTheme: CardThemeData(
        color: AppPalette.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        elevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppPalette.panelRaised.withValues(alpha: 0.92),
        hintStyle: textTheme.bodyMedium,
        labelStyle: textTheme.bodyMedium,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 18,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: const BorderSide(color: AppPalette.line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: const BorderSide(color: AppPalette.line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: const BorderSide(color: AppPalette.primary, width: 1.2),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppPalette.ink,
          foregroundColor: AppPalette.background,
          elevation: 0,
          textStyle: textTheme.titleMedium,
          minimumSize: const Size.fromHeight(58),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
        ),
      ),
      chipTheme: base.chipTheme.copyWith(
        backgroundColor: AppPalette.panelRaised,
        selectedColor: AppPalette.primarySoft,
        side: const BorderSide(color: AppPalette.line),
        labelStyle: textTheme.bodyMedium?.copyWith(color: AppPalette.ink),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          backgroundColor: AppPalette.panelRaised,
          foregroundColor: AppPalette.ink,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
        ),
      ),
      dividerColor: AppPalette.line,
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppPalette.panelRaised,
        contentTextStyle: textTheme.bodyMedium?.copyWith(color: AppPalette.ink),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        behavior: SnackBarBehavior.floating,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: AppPalette.ink,
        elevation: 0,
      ),
    );
  }

  static ThemeData get light => dark;
}
