import 'package:flutter/material.dart';

class AppTheme {
  // Colores generales del modo claro.
  static const Color colorPrimario = Color(0xFF3867D6);
  static const Color colorTexto = Color(0xFF202A3A);
  static const Color colorTextoSecundario = Color(0xFF7B8494);
  static const Color colorFondo = Color(0xFFF5F7FB);
  static const EdgeInsets inputMargin = EdgeInsets.symmetric(vertical: 8);
  static const double padding = 20;

  static const EdgeInsets inputPadding = EdgeInsets.symmetric(
    horizontal: 12,
    vertical: 10,
  );

  // TEMA CLARO
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,

      scaffoldBackgroundColor: colorFondo,
      primaryColor: colorPrimario,

      colorScheme: ColorScheme.fromSeed(
        seedColor: colorPrimario,
        brightness: Brightness.light,
        surface: Colors.white,
      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: colorFondo,
        foregroundColor: colorTexto,
        elevation: 0,
        centerTitle: true,
      ),

      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),

      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorPrimario,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }

  // TEMA OSCURO
  static ThemeData get darkTheme {
    const naranja = Color(0xFFFF922B);
    const fondo = Color(0xFF151515);
    const superficie = Color(0xFF222222);
    const campo = Color(0xFF303030);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,

      scaffoldBackgroundColor: fondo,
      primaryColor: naranja,

      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: naranja,
        onPrimary: Color(0xFF151515),
        secondary: Color(0xFFFFB366),
        onSecondary: Color(0xFF151515),
        error: Color(0xFFFF6B6B),
        onError: Color(0xFF151515),
        surface: superficie,
        onSurface: Color(0xFFF5F5F5),
        surfaceContainerHighest: campo,
        onSurfaceVariant: Color(0xFFB0B0B0),
        outline: Color(0xFF555555),
        outlineVariant: Color(0xFF3A3A3A),
      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: fondo,
        foregroundColor: Color(0xFFF5F5F5),
        elevation: 0,
        centerTitle: true,
      ),

      cardTheme: CardThemeData(
        color: superficie,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),

      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: campo,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: naranja,
          foregroundColor: const Color(0xFF151515),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }
}
