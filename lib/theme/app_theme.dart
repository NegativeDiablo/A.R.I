import 'package:flutter/material.dart';

class AppTheme {
  // Escala de Grises Elegante (Base A.R.I.)
  static const Color bgDark = Color(0xFF0B0F19);
  static const Color bgCard = Color(0xFF111827);
  static const Color bgCardHover = Color(0xFF1F2937);
  static const Color borderDark = Color(0xFF374151);

  // Morado Qwen (Color Resaltante A.R.I.)
  static const Color qwenPurple = Color(0xFF7C3AED);
  static const Color qwenPurpleLight = Color(0xFFA78BFA);
  static const Color qwenPurpleDark = Color(0xFF5B21B6);
  static const Color purpleAccent = Color(0xFF9333EA);

  // Indicadores de Estado A.R.I.
  static const Color emeraldAccent = Color(0xFF10B981);
  static const Color amberAccent = Color(0xFFF59E0B);
  static const Color roseAccent = Color(0xFFEF4444);
  static const Color cyanAccent = Color(0xFF06B6D4);

  // Texto
  static const Color textMain = Color(0xFFF9FAFB);
  static const Color textMuted = Color(0xFF9CA3AF);
  static const Color textCode = Color(0xFFE5E7EB);

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: bgDark,
      primaryColor: qwenPurple,
      colorScheme: const ColorScheme.dark(
        primary: qwenPurple,
        secondary: qwenPurpleLight,
        surface: bgCard,
        error: roseAccent,
      ),
      textTheme: ThemeData.dark().textTheme.apply(
        bodyColor: textMain,
        displayColor: textMain,
        fontFamily: 'sans-serif',
      ),
      cardTheme: CardThemeData(
        color: bgCard,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: borderDark, width: 1),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: bgDark,
        elevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: textMain),
      ),
    );
  }
}
