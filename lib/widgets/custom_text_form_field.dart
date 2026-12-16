import 'package:flutter/material.dart';
import 'package:calculadorafin/theme/apptheme.dart';

class CustomTextFormField extends StatelessWidget {
  final IconData? suffixIcon;
  final IconData? icon;

  final String formProperty;
  final Map<String, String> formValues;

  const CustomTextFormField({
    super.key,
    this.suffixIcon,
    this.icon,
    required this.formProperty,
    required this.formValues,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autofocus: true,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      onChanged: (value) {
        formValues[formProperty] = value;
      },

      // Validamos que sea una cantidad numérica.
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Introduce una cantidad';
        }

        final numero = double.tryParse(value.replaceAll(',', '.'));

        if (numero == null) {
          return 'Introduce un número válido';
        }

        if (numero < 0) {
          return 'La cantidad no puede ser negativa';
        }

        return null;
      },

      autovalidateMode: AutovalidateMode.onUserInteraction,

      decoration: InputDecoration(
        hintText: '0,00',
        prefixIcon: icon != null ? Icon(icon, color: AppTheme.iconColor) : null,
        suffixIcon: suffixIcon != null
            ? Icon(suffixIcon, color: AppTheme.iconColor)
            : null,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.grey),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppTheme.primary, width: 2),
        ),
      ),
    );
  }
}
