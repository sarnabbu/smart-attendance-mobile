// OWNER: ខី វណ្ណារ៉ុង ONLY — Style 9: Ocean Blue & Sky Cyan Theme
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color ocean900 = Color(0xFF0C4A6E);
  static const Color ocean700 = Color(0xFF0369A1);
  static const Color ocean600 = Color(0xFF0284C7);
  static const Color cobalt600 = Color(0xFF2563EB);
  static const Color sky50 = Color(0xFFF0F9FF);
  static const Color sky100 = Color(0xFFE0F2FE);
  static const Color sky200 = Color(0xFFBAE6FD);
  static const Color slate900 = Color(0xFF0F172A);
  static const Color slate600 = Color(0xFF475569);
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color danger = Color(0xFFE11D48);
}

class AppTheme {
  static ThemeData get style9OceanBlue {
    final baseText = GoogleFonts.battambangTextTheme();
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.sky50,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.ocean600,
        primary: AppColors.ocean600,
        secondary: AppColors.cobalt600,
        surface: Colors.white,
      ),
      textTheme: baseText.copyWith(
        headlineSmall: GoogleFonts.kantumruyPro(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: AppColors.ocean900,
        ),
        titleLarge: GoogleFonts.kantumruyPro(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: AppColors.ocean900,
        ),
        titleMedium: GoogleFonts.kantumruyPro(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: AppColors.ocean900,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.ocean900,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.kantumruyPro(
          fontSize: 17,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.sky200),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.sky200),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.ocean600, width: 1.8),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.ocean600,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: GoogleFonts.kantumruyPro(
            fontSize: 14.5,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.sky200),
        ),
      ),
    );
  }
}
