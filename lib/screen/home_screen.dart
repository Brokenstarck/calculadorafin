import 'package:flutter/material.dart';
import 'package:calculadorafin/theme/apptheme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Conversor de monedas'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppTheme.padding),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,

          children: [
            const Text(
              'Conversor de divisas',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppTheme.colorTexto,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Convierte monedas de forma sencilla.',
              style: TextStyle(color: AppTheme.colorTextoSecundario),
            ),
          ],
        ),
      ),
    );
  }
}
