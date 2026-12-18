import 'package:flutter/material.dart';
import 'package:calculadorafin/theme/apptheme.dart';

class ApiUpdateInfo extends StatelessWidget {
  final String fecha;

  const ApiUpdateInfo({super.key, required this.fecha});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(
          Icons.update,
          size: 16,
          color: AppTheme.colorTextoSecundario,
        ),
        const SizedBox(width: 6),
        Text(
          'Última actualización: $fecha',
          style: const TextStyle(
            fontSize: 12,
            color: AppTheme.colorTextoSecundario,
          ),
        ),
      ],
    );
  }
}
