import 'package:flutter/material.dart';
import 'package:calculadorafin/theme/apptheme.dart';
import 'package:calculadorafin/widgets/custom_text_form_field.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final Map<String, String> formValues = {};
  String? monedaOrigen;
  String? monedaDestino;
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

            const SizedBox(height: 30),

            const Text(
              'Cantidad',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            CustomTextFormField(
              formProperty: 'cantidad',
              formValues: formValues,
              icon: Icons.attach_money,
            ),
          ],
        ),
      ),
    );
  }
}
