import 'package:material_ui/material_ui.dart';

class AppTheme {
  static const Color primary = Colors.red;
  static const Color primarytext = Colors.white;
  static const Color iconColor = Colors.white;

  static final ThemeData lightTheme = ThemeData.light().copyWith(
    appBarTheme: AppBarTheme(
      backgroundColor: primary,
      iconTheme: IconThemeData(size: 50, weight: 30, color: Colors.white),
    ),

    listTileTheme: ListTileThemeData(iconColor: primary),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: primarytext,
        padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: primary, width: 2),
        ),
      ),
    ),

    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: primary,
      foregroundColor: primarytext,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: primarytext,
        elevation: 20,
        shadowColor: Colors.black,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      ),
    ),
    textTheme: TextTheme(bodyLarge: TextStyle(color: primarytext)),
    cardTheme: CardThemeData(
      color: const Color.fromARGB(255, 24, 24, 24).withOpacity(0.7),
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      margin: EdgeInsets.all(7),
    ),
    iconTheme: IconThemeData(color: primary),
  );
}
