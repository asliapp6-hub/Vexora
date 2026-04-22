import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  AppTheme._();

  // ── Palette ──────────────────────────────────────────────
  static const Color primary     = Color(0xFF00E5FF); // electric cyan
  static const Color primaryDark = Color(0xFF0097A7);
  static const Color accent      = Color(0xFFFF3D00); // hot orange-red
  static const Color gold        = Color(0xFFFFD600);
  static const Color live        = Color(0xFFFF1744);
  static const Color online      = Color(0xFF00E676);

  static const Color background    = Color(0xFF07090F); // near-black navy
  static const Color surface       = Color(0xFF0E1420);
  static const Color surfaceLight  = Color(0xFF151D2E);
  static const Color surfaceBright = Color(0xFF1B2538);
  static const Color border        = Color(0xFF1E2A3D);
  static const Color borderLight   = Color(0xFF253042);

  static const Color textPrimary   = Color(0xFFECF0F1);
  static const Color textSecondary = Color(0xFF7F8FA6);
  static const Color textMuted     = Color(0xFF3D5068);

  // ── TextTheme helper ─────────────────────────────────────
  static TextTheme get _text => TextTheme(
    displayLarge: GoogleFonts.rajdhani(
        color: textPrimary, fontWeight: FontWeight.w900, letterSpacing: -1),
    displayMedium: GoogleFonts.rajdhani(
        color: textPrimary, fontWeight: FontWeight.w800),
    displaySmall: GoogleFonts.rajdhani(
        color: textPrimary, fontWeight: FontWeight.w700),
    headlineLarge: GoogleFonts.rajdhani(
        color: textPrimary, fontWeight: FontWeight.w700, letterSpacing: 0.5),
    headlineMedium: GoogleFonts.rajdhani(
        color: textPrimary, fontWeight: FontWeight.w600),
    titleLarge: GoogleFonts.rajdhani(
        color: textPrimary, fontWeight: FontWeight.w700, fontSize: 20),
    titleMedium: GoogleFonts.rajdhani(
        color: textPrimary, fontWeight: FontWeight.w600, fontSize: 16),
    titleSmall: GoogleFonts.rajdhani(
        color: textPrimary, fontWeight: FontWeight.w600, fontSize: 14),
    bodyLarge:  GoogleFonts.inter(color: textPrimary, fontSize: 15),
    bodyMedium: GoogleFonts.inter(color: textSecondary, fontSize: 13),
    bodySmall:  GoogleFonts.inter(color: textMuted, fontSize: 12),
    labelLarge: GoogleFonts.rajdhani(
        color: textPrimary, fontWeight: FontWeight.w700,
        fontSize: 13, letterSpacing: 0.8),
    labelMedium: GoogleFonts.rajdhani(
        color: textSecondary, fontSize: 11, letterSpacing: 1),
    labelSmall: GoogleFonts.rajdhani(
        color: textMuted, fontSize: 10, letterSpacing: 1.5),
  );

  // ── Main Theme ───────────────────────────────────────────
  static ThemeData get darkTheme => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: background,
    primaryColor: primary,
    colorScheme: const ColorScheme.dark(
      primary: primary,
      secondary: accent,
      surface: surface,
      error: live,
    ),
    textTheme: _text,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      iconTheme: const IconThemeData(color: textPrimary),
      titleTextStyle: GoogleFonts.rajdhani(
        color: textPrimary, fontSize: 22,
        fontWeight: FontWeight.w800, letterSpacing: 1,
      ),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: surface,
      selectedItemColor: primary,
      unselectedItemColor: textMuted,
      type: BottomNavigationBarType.fixed,
      elevation: 20,
      showSelectedLabels: true,
      showUnselectedLabels: true,
    ),
    cardTheme: CardTheme(
      color: surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: border),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: surfaceLight,
      hintStyle: GoogleFonts.inter(color: textMuted, fontSize: 14),
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: primary, width: 1.5),
      ),
      prefixIconColor: textMuted,
      suffixIconColor: textMuted,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: background,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: GoogleFonts.rajdhani(fontWeight: FontWeight.w700, fontSize: 15),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: primary,
        side: const BorderSide(color: primary),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: GoogleFonts.rajdhani(fontWeight: FontWeight.w700, fontSize: 15),
      ),
    ),
    dividerTheme: const DividerThemeData(color: border, thickness: 0.5),
    iconTheme: const IconThemeData(color: textSecondary),
  );
}
