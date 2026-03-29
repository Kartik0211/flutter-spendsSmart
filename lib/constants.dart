import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color primaryPurple = Color(0xFF6A5ACD);
  static const Color accentOrange = Color(0xFFFF6B45);
  static const Color darkNavy = Color(0xFF1A1A2E);
  static const Color successGreen = Color(0xFF2ECC71);
  static const Color background = Color(0xFFF8F9FA); // Light background
  static const Color textLight = Color(0xFF8A8A8E);
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: AppColors.primaryPurple,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primaryPurple,
        primary: AppColors.primaryPurple,
        secondary: AppColors.accentOrange,
        background: AppColors.background,
      ),
      textTheme: GoogleFonts.poppinsTextTheme().copyWith(
        displayLarge: GoogleFonts.poppins(color: AppColors.darkNavy, fontWeight: FontWeight.bold),
        displayMedium: GoogleFonts.poppins(color: AppColors.darkNavy, fontWeight: FontWeight.bold),
        bodyLarge: GoogleFonts.poppins(color: AppColors.darkNavy),
        bodyMedium: GoogleFonts.poppins(color: AppColors.textLight),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: AppColors.darkNavy),
        titleTextStyle: TextStyle(
          color: AppColors.darkNavy,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryPurple,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }
}
