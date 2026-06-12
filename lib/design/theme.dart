import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DriftTheme {
  static const Color background = Color(0xFF0A0E1A);
  static const Color cardColor = Color(0x12FFFFFF);
  static const Color accent = Color(0xFF7B9CFF);
  static const Color secondaryAccent = Color(0xFFA78BFA);
  static const Color textPrimary = Color(0xFFF0F4FF);
  static const Color textSecondary = Color(0x8CF0F4FF);

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      primaryColor: accent,
      colorScheme: const ColorScheme.dark(
        primary: accent,
        secondary: secondaryAccent,
        surface: cardColor,
      ),
      textTheme: GoogleFonts.interTextTheme().apply(
        bodyColor: textPrimary,
        displayColor: textPrimary,
      ),
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      hoverColor: Colors.transparent,
    );
  }
}
