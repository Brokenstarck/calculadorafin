import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:calculadorafin/screen/screen.dart';
import 'package:calculadorafin/theme/apptheme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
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

  // Recuperamos el tema guardado.
  @override
  void initState() {
    super.initState();
    cargarTema();
  }

  Future<void> cargarTema() async {
    final preferencias = await SharedPreferences.getInstance();

    final temaGuardado = preferencias.getString('themeMode');

    if (!mounted) return;

    setState(() {
      themeMode = temaGuardado == 'dark' ? ThemeMode.dark : ThemeMode.light;

      cargando = false;
    });
  }

  // Cambiamos y guardamos el tema.
  Future<void> cambiarTema(ThemeMode nuevoTema) async {
    setState(() {
      themeMode = nuevoTema;
    });

    final preferencias = await SharedPreferences.getInstance();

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
          : HomeScreen(currentTheme: themeMode, onThemeChanged: cambiarTema),
    );
  }
}
