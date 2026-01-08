import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTypography {
  static TextTheme get textTheme {
    final baseTheme = GoogleFonts.plusJakartaSansTextTheme();
    return baseTheme.copyWith(
      displayLarge: GoogleFonts.plusJakartaSans(
        textStyle: baseTheme.displayLarge,
        fontSize: 32,
        fontWeight: FontWeight.bold,
        letterSpacing: -0.5,
      ),
      headlineLarge: GoogleFonts.plusJakartaSans(
        textStyle: baseTheme.headlineLarge,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
      bodyLarge: GoogleFonts.plusJakartaSans(
        textStyle: baseTheme.bodyLarge,
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
      bodyMedium: GoogleFonts.plusJakartaSans(
        textStyle: baseTheme.bodyMedium,
        fontSize: 15,
        fontWeight: FontWeight.w400,
        height: 1.5,
      ),
      labelLarge: GoogleFonts.plusJakartaSans(
        textStyle: baseTheme.labelLarge,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      labelSmall: GoogleFonts.plusJakartaSans(
        textStyle: baseTheme.labelSmall,
        fontSize: 11,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
      ),
    );
  }
}
