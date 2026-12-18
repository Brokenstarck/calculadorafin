import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:calculadorafin/theme/apptheme.dart';
import 'package:calculadorafin/screen/screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode themeMode = ThemeMode.light;

  bool cargando = true;

  late SharedPreferences preferencias;

  @override
  void initState() {
    super.initState();
    cargarPreferencias();
  }

  // Recupera el tema guardado al iniciar la aplicación.
  Future<void> cargarPreferencias() async {
    preferencias = await SharedPreferences.getInstance();

    final temaGuardado = preferencias.getString('themeMode');

    if (!mounted) return;

    setState(() {
      themeMode = temaGuardado == 'dark' ? ThemeMode.dark : ThemeMode.light;

      cargando = false;
    });
  }

  // Cambia y guarda el tema seleccionado.
  Future<void> cambiarTema(ThemeMode nuevoTema) async {
    setState(() {
      themeMode = nuevoTema;
    });

    await preferencias.setString(
      'themeMode',
      nuevoTema == ThemeMode.dark ? 'dark' : 'light',
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Conversor de monedas',

      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,

      home: cargando
          ? const Scaffold(body: Center(child: CircularProgressIndicator()))
          : HomeScreen(onThemeChanged: cambiarTema, currentTheme: themeMode),
    );
  }
}
