import 'package:flutter/material.dart';

class AppTheme {
  // Colores principales
  static const Color colorPrimario = Color(0xFF1565C0);
  static const Color colorSecundario = Color(0xFF00BFA5);
  static const Color colorFondo = Color(0xFFF5F7FA);

  // Colores de texto
  static const Color colorTexto = Color(0xFF263238);
  static const Color colorTextoSecundario = Color(0xFF78909C);

  // Estilos generales
  static const double padding = 16.0;
  static const double radioBorde = 12.0;

  // Tema global de la aplicación
  static ThemeData theme = ThemeData(
    useMaterial3: true,

    colorScheme: ColorScheme.fromSeed(
      seedColor: colorPrimario,
      primary: colorPrimario,
      secondary: colorSecundario,
    ),

    scaffoldBackgroundColor: colorFondo,

    appBarTheme: const AppBarTheme(
      backgroundColor: colorPrimario,
      foregroundColor: Colors.white,
      centerTitle: true,
      elevation: 0,
    ),

    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radioBorde),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radioBorde),
      ),
    ),
  );
}
