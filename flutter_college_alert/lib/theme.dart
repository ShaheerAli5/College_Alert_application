import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Color(0xFF3B82F6);
  static const Color accent = Color(0xFF7C3AED);

  static final Gradient softGradient = LinearGradient(
    colors: [primary.withOpacity(0.9), accent.withOpacity(0.9)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static ThemeData get lightTheme {
    final base = ThemeData.light();
    return base.copyWith(
      colorScheme:
          base.colorScheme.copyWith(primary: primary, secondary: accent),
      primaryColor: primary,
      scaffoldBackgroundColor: const Color(0xFFF6F8FB),
      appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          foregroundColor: Colors.black87),
      textTheme: base.textTheme.apply(fontFamily: 'Roboto'),
      floatingActionButtonTheme:
          const FloatingActionButtonThemeData(elevation: 6),
    );
  }

  static ThemeData get darkTheme {
    final base = ThemeData.dark();
    return base.copyWith(
      colorScheme:
          base.colorScheme.copyWith(primary: primary, secondary: accent),
      primaryColor: primary,
      scaffoldBackgroundColor: const Color(0xFF0B1020),
      appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent, elevation: 0, centerTitle: true),
      textTheme: base.textTheme.apply(fontFamily: 'Roboto'),
      floatingActionButtonTheme:
          const FloatingActionButtonThemeData(elevation: 6),
    );
  }
}
