import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const primaryDark = Color(0xFF0D1B2A);
  static const primaryBlue = Color(0xFF1B263B);
  static const accentBlue = Color(0xFF415A77);
  static const surfaceWhite = Color(0xFFFFFFFF);
  static const statusActive = Color(0xFF00E676);
  static const statusInactive = Color(0xFF78909C);
  static const statusAlert = Color(0xFFFF5252);
  static const backgroundLight = Color(0xFFF5F7FA);
  static const textSecondary = Color(0xFFB0BEC5);
}

class AppTheme {
  static ThemeData get darkTheme {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.primaryDark,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.statusActive,
        secondary: AppColors.accentBlue,
        surface: AppColors.primaryBlue,
        error: AppColors.statusAlert,
      ),
    );

    return base.copyWith(
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.primaryDark,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.inter(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: AppColors.surfaceWhite,
        ),
        iconTheme: const IconThemeData(color: AppColors.surfaceWhite),
      ),
      cardTheme: CardThemeData(
        color: AppColors.primaryBlue,
        elevation: 8,
        shadowColor: Colors.black.withValues(alpha: 0.25),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.primaryDark,
        selectedItemColor: AppColors.statusActive,
        unselectedItemColor: AppColors.textSecondary,
        type: BottomNavigationBarType.fixed,
        elevation: 12,
      ),
      sliderTheme: const SliderThemeData(
        activeTrackColor: AppColors.statusActive,
        inactiveTrackColor: AppColors.accentBlue,
        thumbColor: AppColors.statusActive,
        overlayColor: Color(0x3300E676),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.statusActive;
          }
          return AppColors.textSecondary;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.statusActive.withValues(alpha: 0.35);
          }
          return AppColors.accentBlue;
        }),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.primaryBlue,
        contentTextStyle: GoogleFonts.inter(color: AppColors.surfaceWhite),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      textTheme: TextTheme(
        headlineLarge: GoogleFonts.inter(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: AppColors.surfaceWhite,
        ),
        headlineMedium: GoogleFonts.inter(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: AppColors.surfaceWhite,
        ),
        titleMedium: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AppColors.surfaceWhite,
        ),
        bodyMedium: GoogleFonts.inter(
          fontSize: 14,
          color: AppColors.surfaceWhite,
        ),
        bodySmall: GoogleFonts.inter(
          fontSize: 12,
          color: AppColors.textSecondary,
        ),
        labelLarge: GoogleFonts.robotoMono(
          fontSize: 32,
          fontWeight: FontWeight.w600,
          color: AppColors.surfaceWhite,
        ),
      ),
    );
  }
}
