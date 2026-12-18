import 'package:flutter/material.dart';
import 'package:calculadorafin/theme/apptheme.dart';

class ConversionResult extends StatelessWidget {
  final double? resultado;
  final String? monedaDestino;

  const ConversionResult({
    super.key,
    required this.resultado,
    required this.monedaDestino,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              'Resultado de la conversión',
              style: TextStyle(color: AppTheme.colorTextoSecundario),
            ),
            const SizedBox(height: 12),
            Text(
              resultado == null
                  ? '--'
                  : '${resultado!.toStringAsFixed(2)} $monedaDestino',
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppTheme.colorPrimario,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
